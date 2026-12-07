/// Legal & policy navigation / content block matching Figma `Terms Of Conditions`.
class LegalSectionModel {
  const LegalSectionModel({
    required this.id,
    required this.title,
    required this.summary,
    required this.bodyParagraphs,
  });

  final String id;
  final String title;
  final String summary;
  final List<String> bodyParagraphs;
}

class FaqItemModel {
  const FaqItemModel({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;
}
