import '../../content/models.dart';

/// Case-insensitive match of [query] against the given strings.
bool textMatches(String query, Iterable<String> haystack) {
  final needle = query.trim().toLowerCase();
  return needle.isEmpty || haystack.join(' ').toLowerCase().contains(needle);
}

bool projectMatches(Project project, String query, String language) =>
    textMatches(query, [
      for (final text in [
        project.title,
        project.meta,
        project.description,
        project.myPart,
        project.challenge,
      ])
        text.of(language),
      ...project.stack,
    ]);

bool experienceMatches(Experience item, String query, String language) =>
    textMatches(query, [
      for (final text in [
        item.period,
        item.role,
        item.organisation,
        ...item.points,
      ])
        text.of(language),
    ]);

bool skillMatches(SkillGroup group, String query, String language) =>
    textMatches(query, [group.name.of(language), group.items.of(language)]);
