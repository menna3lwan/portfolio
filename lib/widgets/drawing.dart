import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// A scene of the GitHub profile README, exported by scripts/drawings.py.
///
/// Everything is drawn where it ends up. The tracks only say where a part was
/// before that, so a drawing makes sense without them.
class Drawing {
  Drawing._(Map<String, dynamic> json)
    : size = Size(_number(json['width']), _number(json['height'])),
      seconds = _number(json['seconds']),
      parts = Part._list(json['parts']);

  final Size size;
  final double seconds;
  final List<Part> parts;

  static final _all = <String, Drawing>{};

  /// Reads every drawing. The text says it all without them, so a download
  /// that fails only leaves their places empty.
  static Future<void> load() async {
    try {
      final json = await rootBundle.loadString('assets/drawings.json');
      for (final MapEntry(:key, :value)
          in (jsonDecode(json) as Map<String, dynamic>).entries) {
        _all[key] = Drawing._(value as Map<String, dynamic>);
      }
    } on FlutterError catch (error) {
      debugPrint('No drawings: $error');
    }
  }

  static Drawing? named(String name) => _all[name];

  static Iterable<String> get names => _all.keys;

  /// Every line of text in the drawing, in English.
  Iterable<String> get words sync* {
    final waiting = [...parts];
    while (waiting.isNotEmpty) {
      switch (waiting.removeLast()) {
        case Group(:final parts):
          waiting.addAll(parts);
        case Words(:final text):
          yield text;
        case Shape():
      }
    }
  }
}

/// Something a drawing is made of.
sealed class Part {
  const Part(this.track);

  /// How it moves, if it does.
  final Track? track;

  static List<Part> _list(Object? json) => [
    for (final part in json! as List) Part._from(part as Map<String, dynamic>),
  ];

  static Part _from(Map<String, dynamic> json) {
    final track = json['track'] == null
        ? null
        : Track._(json['track'] as Map<String, dynamic>);
    if (json.containsKey('parts')) return Group._(json, track);
    if (json.containsKey('words')) return Words._(json, track);
    return Shape._(json, track);
  }
}

/// Parts that move or are placed together.
final class Group extends Part {
  Group._(Map<String, dynamic> json, super.track)
    : parts = Part._list(json['parts']),
      place = switch (json['place']) {
        [final a, final b, final c, final d, final x, final y] =>
          // The six numbers of an SVG matrix, column by column.
          Float64List.fromList([
            ...[a, b, 0, 0].map(_number),
            ...[c, d, 0, 0].map(_number),
            ...[0, 0, 1, 0].map(_number),
            ...[x, y, 0, 1].map(_number),
          ]),
        _ => null,
      },
      clip = json['clip'] == null ? null : _box(json['clip'] as List);

  final List<Part> parts;
  final Float64List? place;
  final RRect? clip;
}

/// An outline that is filled, stroked or both. Colors are names from the
/// palette, or fixed ones such as #ffd04a.
final class Shape extends Part {
  Shape._(Map<String, dynamic> json, super.track)
    : path = switch (json) {
        {'rect': final List<dynamic> box} => Path()..addRRect(_box(box)),
        {'circle': [final x, final y, final r]} =>
          Path()..addOval(
            Rect.fromCircle(
              center: Offset(_number(x), _number(y)),
              radius: _number(r),
            ),
          ),
        _ => _outline(json['path'] as String),
      },
      dash = switch (json['dash']) {
        [final on, final off] => (_number(on), _number(off)),
        _ => null,
      },
      fill = json['fill'] as String?,
      stroke = json['stroke'] as String?,
      width = _number(json['width'] ?? 0),
      round = json['round'] == true,
      fillAlpha = _number(json['fill alpha'] ?? 1),
      strokeAlpha = _number(json['stroke alpha'] ?? 1);

  final Path path;
  final (double, double)? dash;
  final String? fill;
  final String? stroke;
  final double width;
  final bool round;
  final double fillAlpha;
  final double strokeAlpha;

  /// What the pen follows: the outline, or its dashes.
  late final Path line = switch (dash) {
    (final on, final off) => dashed(path, on, off),
    null => path,
  };

  /// The first part of the line, from 0 (nothing) to 1 (all of it).
  Path upTo(double fraction) {
    final part = Path();
    for (final metric in path.computeMetrics()) {
      part.addPath(
        metric.extractPath(0, metric.length * fraction),
        Offset.zero,
      );
    }
    return part;
  }
}

enum Lettering { sans, bold, pen, arabic }

/// One line of text.
final class Words extends Part {
  Words._(Map<String, dynamic> json, super.track)
    : text = json['words'] as String,
      at = _offset(json['at'] as List),
      size = _number(json['size']),
      face = Lettering.values.byName(json['face'] as String),
      color = json['fill'] as String,
      room = _number(json['room']),
      spacing = _number(json['spacing'] ?? 0),
      anchor = switch (json['anchor']) {
        'middle' => 0.5,
        'end' => 1,
        _ => 0,
      };

  final String text;

  /// The baseline, at the start, middle or end of the text.
  final Offset at;
  final double anchor;
  final double size;
  final Lettering face;
  final String color;
  final double spacing;

  /// The width of the English text, which the drawing was laid out around.
  final double room;
}

enum Moves { opacity, transform, trim }

/// Values at given seconds, eased in between like CSS keyframes.
class Track {
  Track._(Map<String, dynamic> json)
    : of = Moves.values.byName(json['of'] as String),
      _curve = switch (json['ease']) {
        'linear' => Curves.linear,
        'ease-in' => Curves.easeIn,
        'ease-out' => Curves.easeOut,
        _ => Curves.easeInOut,
      },
      _keys = [
        for (final key in json['keys'] as List? ?? const [])
          (key as List).map(_number).toList(),
      ],
      _rest = (json['rest'] as List).map(_number).toList(),
      about = json['about'] == null
          ? Offset.zero
          : _offset(json['about'] as List);

  final Moves of;
  final Curve _curve;

  /// The second first, then the value.
  final List<List<double>> _keys;
  final List<double> _rest;

  /// The point that turns and scales leave where it is.
  final Offset about;

  /// The value at [second], or the one the drawing rests on without it: an
  /// opacity, a fraction, or `[x, y, degrees, scale x, scale y, skew]`.
  List<double> at(double? second) {
    if (second == null || _keys.isEmpty) return _rest;
    final next = _keys.indexWhere((key) => key.first > second);
    if (next == -1) return _keys.last.sublist(1);
    if (next == 0) return _keys.first.sublist(1);
    final from = _keys[next - 1];
    final to = _keys[next];
    final t = _curve.transform((second - from.first) / (to.first - from.first));
    return [
      for (var i = 1; i < from.length; i++) from[i] + (to[i] - from[i]) * t,
    ];
  }
}

// ------------------------------------------------------------------- reading

double _number(Object? value) => (value! as num).toDouble();

Offset _offset(List<dynamic> at) => Offset(_number(at[0]), _number(at[1]));

RRect _box(List<dynamic> box) {
  final [x, y, width, height, radius] = box.map(_number).toList();
  return RRect.fromLTRBR(x, y, x + width, y + height, Radius.circular(radius));
}

final _command = RegExp('([MLQCZ])([^MLQCZ]*)');

/// Reads the absolute M, L, Q, C and Z that the exporter writes.
Path _outline(String data) {
  final path = Path();
  for (final match in _command.allMatches(data)) {
    final n = [
      for (final number in match[2]!.split(' '))
        if (number.isNotEmpty) double.parse(number),
    ];
    switch (match[1]) {
      case 'M':
        path.moveTo(n[0], n[1]);
      case 'L':
        path.lineTo(n[0], n[1]);
      case 'Q':
        path.quadraticBezierTo(n[0], n[1], n[2], n[3]);
      case 'C':
        path.cubicTo(n[0], n[1], n[2], n[3], n[4], n[5]);
      case 'Z':
        path.close();
    }
  }
  return path;
}

/// [path] in strokes as long as [on], with gaps as long as [off].
Path dashed(Path path, double on, double off) {
  final dashes = Path();
  for (final metric in path.computeMetrics()) {
    for (var at = 0.0; at < metric.length; at += on + off) {
      dashes.addPath(metric.extractPath(at, at + on), Offset.zero);
    }
  }
  return dashes;
}
