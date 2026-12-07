/// Editorial Lookbook outfit entry pairing photography with featured pieces.
class LookbookModel {
  const LookbookModel({
    required this.id,
    required this.lookNumber,
    required this.title,
    required this.season,
    required this.imageAsset,
    required this.notes,
    required this.productIds,
  });

  final String id;
  final String lookNumber;
  final String title;
  final String season;
  final String imageAsset;
  final String notes;
  final List<String> productIds;
}
