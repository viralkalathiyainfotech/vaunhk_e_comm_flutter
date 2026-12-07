/// Category card used on Home Taxonomy and Vault index screens.
class CategoryModel {
  const CategoryModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageAsset,
    this.tag = '',
    this.filterCategory,
    this.filterGender,
  });

  final String id;
  final String title;
  final String subtitle;
  final String imageAsset;
  final String tag;
  final String? filterCategory;
  final String? filterGender;
}

/// Sub-item link under a Vault section (Men, Women, Collections).
class VaultLinkItem {
  const VaultLinkItem({
    required this.title,
    this.subtitle,
    this.filterCategory,
    this.filterCollection,
  });

  final String title;
  final String? subtitle;
  final String? filterCategory;
  final String? filterCollection;
}

/// Expandable or grouped section in Vault detail pages.
class VaultSectionModel {
  const VaultSectionModel({
    required this.heading,
    required this.items,
  });

  final String heading;
  final List<VaultLinkItem> items;
}
