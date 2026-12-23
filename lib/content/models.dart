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

class StickyNote {
  const StickyNote(this.front, this.back);
  final Tx front;
  final Tx back;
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
    this.repository,
  });

  final Tx title;
  final Tx meta;
  final String initial;

  /// File name under `assets/images/`, without the extension.
  final String image;
  final Set<ProjectKind> kinds;
  final Tx description;
  final Tx myPart;
  final Tx challenge;
  final List<String> stack;
  final String? repository;
}

class Experience {
  const Experience(this.period, this.role, this.organisation, this.points);
  final Tx period;
  final Tx role;
  final Tx organisation;
  final List<Tx> points;
}

class PullRequest {
  const PullRequest(this.repository, this.number, this.summary, this.url);
  final String repository;
  final int number;
  final Tx summary;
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
