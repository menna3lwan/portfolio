/// A piece of copy in both supported languages. [ar] falls back to [en] for
/// names and technologies that are not translated.
class Tx {
  const Tx(this.en, [String? ar]) : ar = ar ?? en;

  final String en;
  final String ar;

  String of(String languageCode) => languageCode == 'ar' ? ar : en;
}

enum ProjectKind { professional, freelance, training, team }

enum SkillIcon {
  architecture,
  data,
  quality,
  tooling,
  ai,
  databases,
  languages,
  foundations,
}

class Stat {
  const Stat(this.value, this.label);
  final String value;
  final Tx label;
}

class CurrentRole {
  const CurrentRole(
    this.organisation,
    this.since,
    this.title,
    this.description,
  );
  final Tx organisation;
  final Tx since;
  final Tx title;
  final Tx description;
}

class Principle {
  const Principle(this.title, this.body);
  final Tx title;
  final Tx body;
}

/// A drawing from assets/drawings.json.
class Scene {
  const Scene(this.drawing, this.label, {this.next});
  final String drawing;

  /// What happens in it, for visitors who cannot see it.
  final Tx label;

  /// The button that leads to the scene after this one, if there is one.
  final Tx? next;
}

/// What a line of an answer is about.
enum Aspect { tempting, pick, price }

/// How I would answer a question.
class Answer {
  const Answer(this.lines, this.scenes, {this.button});

  /// Lines without an aspect are plain text. `[words](address)` is a link.
  final List<(Aspect?, Tx)> lines;

  /// Shown one at a time.
  final List<Scene> scenes;

  /// What the visitor taps to try this answer, if there is a choice.
  final Tx? button;
}

/// A question on the wall.
class Case {
  const Case({
    required this.question,
    required this.doodle,
    required this.name,
    required this.answers,
    this.situation,
  });

  /// Broken into lines the way it is written on its note.
  final Tx question;
  final String doodle;

  /// The name that engineers know the answer by.
  final Tx name;

  /// Sets the scene when there is more than one answer to try.
  final Tx? situation;
  final List<Answer> answers;
}

class ProjectFilter {
  const ProjectFilter(this.kind, this.label);

  /// `null` shows every project.
  final ProjectKind? kind;
  final Tx label;
}

class Project {
  const Project({
    required this.title,
    required this.meta,
    required this.initial,
    required this.image,
    required this.kinds,
    required this.description,
    required this.myPart,
    required this.challenge,
    required this.stack,
    this.scene,
    this.links = const [],
    this.note,
  });

  final Tx title;
  final Tx meta;
  final String initial;

  /// The photo is `work-<image>.webp` under `assets/images/`, and the one that
  /// moves is `work-<image>-moving.webp`.
  final String image;
  final Set<ProjectKind> kinds;
  final Tx description;
  final Tx myPart;

  /// `[words](address)` is a link.
  final Tx challenge;
  final Scene? scene;
  final List<String> stack;

  /// Where to see the project: its code, or its page in a store.
  final List<(Tx, String)> links;

  /// Something handwritten next to the links.
  final Tx? note;
}

/// A job that waits for my decision before it goes on JOBY.
class JobNote {
  const JobNote({
    required this.real,
    required this.title,
    required this.place,
    required this.sign,
    required this.onPublish,
    required this.onThrow,
  });

  final bool real;
  final Tx title;
  final Tx place;

  /// What gives it away.
  final Tx sign;

  /// What I say when the visitor publishes it, and when they throw it away.
  final Tx onPublish;
  final Tx onThrow;
}

/// A part of a system, and what it is built with.
class SystemPart {
  const SystemPart(this.doodle, this.name, this.tools, this.description);
  final String doodle;
  final Tx name;
  final List<String> tools;
  final Tx description;
}

class Experience {
  const Experience(this.period, this.role, this.organisation, this.points);
  final Tx period;
  final Tx role;
  final Tx organisation;
  final List<Tx> points;
}

class PullRequest {
  const PullRequest({
    required this.repository,
    required this.number,
    required this.title,
    required this.summary,
    required this.scene,
    required this.url,
  });
  final String repository;
  final int number;
  final Tx title;
  final Tx summary;
  final Scene scene;
  final String url;
}

class SkillGroup {
  const SkillGroup(this.name, this.items, this.icon);
  final Tx name;
  final Tx items;
  final SkillIcon icon;
}

class Credential {
  const Credential(this.label, this.title, this.detail);
  final Tx label;
  final Tx title;
  final Tx detail;
}
