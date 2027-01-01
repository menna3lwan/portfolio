import '../../content/models.dart';
import '../../content/portfolio_content.dart';
import '../../widgets/copy.dart';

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
        withoutLinks(text.of(language)),
      ...project.stack,
    ]);

bool collabMatches(String query, String language) => textMatches(query, [
  for (final text in [
    Ui.collab,
    Ui.collabSub,
    Ui.jobyTitle,
    Ui.jobyStory,
    Ui.mennaPart,
    Ui.ismailPart,
    for (final part in jobyParts) ...[part.name, part.description],
  ])
    text.of(language),
  for (final part in jobyParts) ...part.tools,
]);

bool caseMatches(Case item, String query, String language) =>
    textMatches(query, [
      for (final text in [
        item.question,
        item.name,
        ?item.situation,
        for (final answer in item.answers)
          for (final (_, line) in answer.lines) line,
      ])
        withoutLinks(text.of(language)).replaceAll('\n', ' '),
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
