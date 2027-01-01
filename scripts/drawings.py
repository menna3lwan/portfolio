#!/usr/bin/env python3
"""Exports the drawings of the GitHub profile README to assets/drawings.json.

    pip install fonttools uharfbuzz pillow
    python3 scripts/drawings.py <checkout of menna3lwan/menna3lwan>

The README has them as SVGs with CSS animations. The site plays the same scenes
on its own canvas, so that they follow its theme and its language. Here colors
stay names (ink, card...), words stay words, and an animation becomes a list of
[second, value] keys. Arabic words live in lib/content/drawing_words.dart.
"""

import json
import math
import re
import sys
import xml.etree.ElementTree as ET
from html import escape
from pathlib import Path

from fontTools.misc.transform import Transform
from fontTools.pens.boundsPen import BoundsPen
from fontTools.pens.recordingPen import RecordingPen
from fontTools.svgLib.path.parser import parse_path

ROOT = Path(__file__).resolve().parent.parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(sys.argv[1]) / 'assets/src'))

import ink  # noqa: E402

ink.FONTS = ROOT / 'assets/fonts'

import answers  # noqa: E402
import build  # noqa: E402
import cases  # noqa: E402
import collab  # noqa: E402
import fixes  # noqa: E402
import labels  # noqa: E402

NAMES = {name: name for name in ink.LIGHT}
SECONDS_PER_LETTER = .055


class Words(ink.Face):
    """A font that leaves words as they are and notes the room they take."""

    def __init__(self, name, file, weight=None):
        super().__init__(file, weight)
        self.name = name

    def text(self, text, size, x, y, fill, anchor='start', attrs='', track=0):
        return (
            f'<text face="{self.name}" size="{size}" x="{x}" y="{y}" fill="{fill}" anchor="{anchor}" '
            f'room="{self.width(text, size, track)}" spacing="{track}">{escape(text)}</text>'
        )

    def outlines(self, text, size, x, y, track=0):
        """Handwriting that is shown letter by letter, here in one piece."""
        yield escape(json.dumps(['write', text, size, x, y, self.width(text, size, track)]))


# ------------------------------------------------------------------ geometry


def numbers(*values, digits=2):
    return [round(float(v), digits) for v in values]


def outline(d):
    """Absolute M, L, Q, C and Z only, so that the site needs no SVG parser."""
    pen = RecordingPen()
    parse_path(d, pen)
    letters = dict(moveTo='M', lineTo='L', qCurveTo='Q', curveTo='C', closePath='Z')
    return ''.join(
        letters[name] + ' '.join(f'{v:g}' for point in points for v in numbers(*point))
        for name, points in pen.value if name in letters
    )


def matrix(value):
    """An SVG transform as the six numbers of its matrix."""
    result = Transform()
    for name, inside in re.findall(r'(\w+)\(([^)]*)\)', value):
        n = [float(v) for v in re.split(r'[ ,]+', inside.strip())]
        if name == 'translate':
            result = result.translate(*n)
        elif name == 'scale':
            result = result.scale(*n)
        elif name == 'rotate':
            x, y = n[1:] or (0, 0)
            result = result.translate(x, y).rotate(math.radians(n[0])).translate(-x, -y)
        else:
            raise ValueError(f'unknown transform {value}')
    return numbers(*result, digits=4)


def bounds(elements):
    """The box around the outlines of some shapes, as [x, y, width, height]."""
    pen = BoundsPen(None)
    for e in elements:
        get = lambda name: float(e.get(name, 0))  # noqa: B023, E731
        if e.tag == 'rect':
            x, y, w, h = get('x'), get('y'), get('width'), get('height')
        elif e.tag == 'circle':
            r = get('r')
            x, y, w, h = get('cx') - r, get('cy') - r, 2 * r, 2 * r
        elif e.tag == 'path':
            parse_path(e.get('d'), pen)
            continue
        else:
            continue
        parse_path(f'M{x} {y}h{w}v{h}', pen)
    left, top, right, bottom = pen.bounds
    return numbers(left, top, right - left, bottom - top)


# -------------------------------------------------------------------- motion


def motion(value):
    """A CSS transform as [x, y, degrees, scale x, scale y, skew]."""
    x, y, turn, sx, sy, skew = 0, 0, 0, 1, 1, 0
    for name, inside in re.findall(r'(\w+)\(([^)]*)\)', value):
        n = [float(re.sub(r'[a-z]+$', '', v.strip())) for v in inside.split(',')]
        if name == 'translate':
            x, y = n[0], n[1] if len(n) > 1 else 0
        elif name == 'translateX':
            x = n[0]
        elif name == 'translateY':
            y = n[0]
        elif name == 'rotate':
            turn = n[0]
        elif name == 'scale':
            sx = sy = n[0]
        elif name == 'scaleX':
            sx = n[0]
        elif name == 'scaleY':
            sy = n[0]
        elif name == 'skewY':
            skew = n[0]
        else:
            raise ValueError(f'unknown transform {value}')
    return numbers(x, y, turn, sx, sy, skew, digits=3)


class Style:
    """The rules of one drawing's style sheet."""

    def __init__(self, css):
        css = css.replace(ink.STILL, '')
        frame = r'[\d.]+%\{[^}]*\}'
        self.frames = {
            name: re.findall(r'([\d.]+)%\{([\w-]+):([^}]*)\}', body)
            for name, body in re.findall(rf'@keyframes ([\w-]+)\{{((?:{frame})+)\}}', css)
        }
        css = re.sub(rf'@keyframes [\w-]+\{{(?:{frame})+\}}', '', css)
        self.rules = {}
        for selectors, body in re.findall(r'([^{}]+)\{([^}]*)\}', css):
            for selector in selectors.split(','):
                rule = self.rules.setdefault(selector.strip().lstrip('.'), {})
                rule.update(part.split(':', 1) for part in body.split(';') if part)
        found = re.search(r'animation:\S+ ([\d.]+)s', css)
        self.seconds = float(found[1]) if found else 0

    def track(self, name, dash=None):
        """How the parts of one class move, or None if they never do."""
        rule = self.rules.get(name, {})
        frames = self.frames.get(name, [])
        kind = frames[0][1] if frames else 'transform' if 'transform' in rule else 'opacity'
        read = {
            'opacity': lambda v: numbers(v),
            'transform': motion,
            'stroke-dashoffset': lambda v: numbers(1 - float(v) / dash, digits=3),
        }[kind]
        track = {'of': {'stroke-dashoffset': 'trim'}.get(kind, kind)}
        if frames:
            ease = rule['animation'].split(' ')[2]
            if ease != 'ease-in-out':
                track['ease'] = ease
            track['keys'] = [
                numbers(float(at) * self.seconds / 100) + read(value) for at, _, value in frames
            ]
        rest = rule.get(kind, {'opacity': '1', 'transform': 'none', 'stroke-dashoffset': '0'}[kind])
        track['rest'] = read(rest)
        if kind == 'transform' and 'transform-origin' in rule:
            track['about'] = numbers(*(v.removesuffix('px') for v in rule['transform-origin'].split()))
        return track


# --------------------------------------------------------------------- scenes


def parse(body):
    return ET.fromstring(body).iter() if body.startswith('<svg') else ET.fromstring(f'<g>{body}</g>')


def shapes(parent, style, clips, fill=None):
    """The drawing inside an element, as nested lists of parts."""
    parts = []
    for e in parent:
        color = e.get('fill', fill)
        if e.tag in ('defs', 'style', 'clipPath') or color == 'url(#dots)':
            continue
        if e.tag == 'rect' and color == 'sheet' and e.get('x') == '1':
            continue  # The page itself, which the site draws.

        if e.tag == 'g':
            part = {'parts': shapes(e, style, clips, color)}
        elif e.tag == 'text':
            part = {
                'words': e.text, 'at': numbers(e.get('x'), e.get('y')), 'size': float(e.get('size')),
                'face': e.get('face'), 'fill': color, 'room': round(float(e.get('room')), 1),
            }
            if e.get('anchor') != 'start':
                part['anchor'] = e.get('anchor')
            if float(e.get('spacing')):
                part['spacing'] = float(e.get('spacing'))
        elif e.tag == 'path' and e.get('d').startswith('['):
            _, words, size, x, y, room = json.loads(e.get('d'))
            part = {'words': words, 'at': numbers(x, y), 'size': size, 'face': 'pen', 'fill': color, 'room': round(room, 1)}
            track = style.track(e.get('class'))
            shown = next(key for key in track['keys'] if key[1] == 1)
            shown[0] = round(shown[0] + len(words) * SECONDS_PER_LETTER, 2)
            part['track'] = {**track, 'of': 'trim', 'ease': 'linear'}
        else:
            if e.tag == 'path':
                part = {'path': outline(e.get('d'))}
            elif e.tag == 'rect':
                part = {'rect': numbers(*(e.get(k, 0) for k in ('x', 'y', 'width', 'height', 'rx')))}
            elif e.tag == 'circle':
                part = {'circle': numbers(e.get('cx'), e.get('cy'), e.get('r'))}
            else:
                raise ValueError(f'unknown element {e.tag}')
            if color != 'none':
                part['fill'] = color or 'ink'
            if e.get('stroke'):
                part |= {'stroke': e.get('stroke'), 'width': float(e.get('stroke-width', 1))}
                if 'round' in (e.get('stroke-linecap'), e.get('stroke-linejoin')):
                    part['round'] = True
            for paint in ('fill', 'stroke'):
                if alpha := e.get(f'{paint}-opacity'):
                    part[f'{paint} alpha'] = float(alpha)

        dash = [float(v) for v in e.get('stroke-dasharray', '').split()]
        name = e.get('class')
        if name and 'track' not in part:
            part['track'] = style.track(name, dash[0] if dash else None)
        if dash and part.get('track', {}).get('of') != 'trim':
            part['dash'] = dash
        if clip := e.get('clip-path'):
            part['clip'] = clips[clip.removeprefix('url(#').removesuffix(')')]
        if place := e.get('transform'):
            if e.tag != 'g':
                part = {'parts': [part]}
            part['place'] = matrix(place)
        # A group that does nothing is not worth a level.
        parts += part['parts'] if part.keys() == {'parts'} else [part]
    return parts


def scene(svg):
    root = ET.fromstring(svg.replace(' xmlns="http://www.w3.org/2000/svg"', ''))
    style = Style(root.findtext('style'))
    clips = {
        e.get('id'): bounds(e) + numbers(e[0].get('rx', 0)) for e in root.iter('clipPath')
    }
    return {
        'width': int(root.get('width')), 'height': int(root.get('height')),
        'seconds': style.seconds, 'parts': shapes(root, style, clips),
    }


def doodle(still, moving, path, width=44, height=40):
    """A small drawing that moves once when it is asked to."""
    rest, there, back, end = path
    x, y, w, h = bounds(parse(moving))
    keys = [(0, rest), (.35, there), (.75, back), (1.05, end)]
    return {
        'width': width, 'height': height, 'seconds': 1.05,
        'parts': shapes(parse(still), None, {}) + [{
            'parts': shapes(parse(moving), None, {}),
            'track': {
                'of': 'transform', 'keys': [[t] + motion(v) for t, v in keys], 'rest': motion(rest),
                'about': numbers(x + w / 2, y + h / 2),
            },
        }],
    }


def main():
    c = NAMES
    faces = Words('sans', 'atkinson.ttf', 400), Words('bold', 'atkinson.ttf', 700), Words('pen', 'pen.ttf')
    arabic = Words('arabic', 'plex-700.ttf')
    scenes = {f'plug-{step + 1}': scene(cases.plug(c, faces, step)) for step in range(4)}
    for draw in (cases.payment, cases.guard, cases.refresh, answers.reply, answers.edit, answers.late, answers.outage,
                 answers.column, answers.rows, answers.slow, answers.hunt, answers.secret, answers.scope,
                 fixes.storage, fixes.zoom):
        scenes[draw.__name__] = scene(draw(c, faces))
    for first in ('bug', 'switch'):
        scenes[f'friday-{first}'] = scene(answers.friday(c, faces, first))
    scenes['grid'] = scene(fixes.grid(c, faces, arabic))
    scenes['letter'] = scene(labels.letter(c, faces[2], build.seal))
    for name, parts in labels.DOODLES.items():
        scenes[f'doodle-{name}'] = doodle(*parts)
    for name, (width, height, *parts) in collab.doodles(c).items():
        scenes[f'doodle-{name}'] = doodle(*parts, width, height)

    out = ROOT / 'assets/drawings.json'
    lines = (f'{json.dumps(k)}:{json.dumps(v, ensure_ascii=False, separators=(",", ":"))}' for k, v in scenes.items())
    out.write_text('{\n' + ',\n'.join(lines) + '\n}\n')
    print(f'{out.relative_to(ROOT)}: {len(scenes)} drawings, {out.stat().st_size / 1024:.0f} KB')


if __name__ == '__main__':
    main()
