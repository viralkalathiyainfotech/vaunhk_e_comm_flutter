import '../../core/constants/app_images.dart';
import '../models/category_model.dart';
import '../models/lookbook_model.dart';

/// Vault navigation categories, taxonomy blocks, and 18-look SS26 Lookbook data.
abstract final class VaultStaticData {
  static const List<CategoryModel> vaultCategories = [
    CategoryModel(
      id: 'men',
      title: 'MEN',
      subtitle: 'SARTORIAL ARCHITECTURE & OUTERWEAR',
      imageAsset: AppImages.vaultMen,
      tag: 'SS26 // 42 ARTIFACTS',
      filterGender: 'Men',
    ),
    CategoryModel(
      id: 'women',
      title: 'WOMEN',
      subtitle: 'DRAPED TAILORING & SILK FORMS',
      imageAsset: AppImages.vaultWomen,
      tag: 'SS26 // 38 ARTIFACTS',
      filterGender: 'Women',
    ),
    CategoryModel(
      id: 'collections',
      title: 'COLLECTIONS',
      subtitle: 'CURATED CONCEPT EDITIONS & CAPSULES',
      imageAsset: AppImages.vaultCollections,
      tag: 'ARCHIVE // DROP 01',
    ),
    CategoryModel(
      id: 'lookbook',
      title: 'LOOKBOOK',
      subtitle: 'VISUAL STUDY // SPRING-SUMMER 2026',
      imageAsset: AppImages.vaultLookbook,
      tag: '18 EDITORIAL PLATES',
    ),
  ];

  static const List<CategoryModel> homeTaxonomy = [
    CategoryModel(
      id: 'tax-men',
      title: 'MEN',
      subtitle: 'EXPLORE MENSWEAR',
      imageAsset: AppImages.homeVaultMen,
      filterGender: 'Men',
    ),
    CategoryModel(
      id: 'tax-women',
      title: 'WOMEN',
      subtitle: 'EXPLORE WOMENSWEAR',
      imageAsset: AppImages.homeVaultWomen,
      filterGender: 'Women',
    ),
    CategoryModel(
      id: 'tax-collections',
      title: 'COLLECTIONS',
      subtitle: 'VAUNHK CAPSULES',
      imageAsset: AppImages.homeVaultCollections,
    ),
    CategoryModel(
      id: 'tax-lookbook',
      title: 'LOOKBOOK',
      subtitle: 'SS26 CAMPAIGN',
      imageAsset: AppImages.homeVaultLookbook,
    ),
  ];

  static const List<VaultSectionModel> menSections = [
    VaultSectionModel(
      heading: 'READY TO WEAR',
      items: [
        VaultLinkItem(title: 'Outerwear & Coats', subtitle: 'Trench, suede & Melton wool', filterCategory: 'Outerwear'),
        VaultLinkItem(title: 'Tailoring & Blazers', subtitle: 'Floating canvas construction', filterCategory: 'Tailoring'),
        VaultLinkItem(title: 'Fine Knitwear', subtitle: 'Cashmere-silk 18gg & merino', filterCategory: 'Knitwear'),
        VaultLinkItem(title: 'Architectural Trousers', subtitle: 'Wide-pleat & virgin wool', filterCategory: 'Trousers'),
        VaultLinkItem(title: 'Poplin Shirting', subtitle: 'Giza 120/2 crisp cotton', filterCategory: 'Shirting'),
      ],
    ),
    VaultSectionModel(
      heading: 'OBJECTS & LEATHER',
      items: [
        VaultLinkItem(title: 'Small Leather Goods', subtitle: 'Box calfskin satchels', filterCategory: 'Leather Goods'),
        VaultLinkItem(title: 'Goodyear Footwear', subtitle: 'Square-toe & Vibram treads', filterCategory: 'Footwear'),
      ],
    ),
    VaultSectionModel(
      heading: 'CURATED EDITS',
      items: [
        VaultLinkItem(title: 'EDITION // SS26 Arrivals', subtitle: 'First campaign release', filterCollection: 'EDITION // SS26'),
        VaultLinkItem(title: 'MONOLITH Core Uniform', subtitle: 'Permanent tonal wardrobe', filterCollection: 'VAUNHK CORE'),
      ],
    ),
  ];

  static const List<VaultSectionModel> womenSections = [
    VaultSectionModel(
      heading: 'READY TO WEAR',
      items: [
        VaultLinkItem(title: 'Outerwear & Trench', subtitle: 'Technical gabardine & wool', filterCategory: 'Outerwear'),
        VaultLinkItem(title: 'Sculpted Tailoring', subtitle: 'Asymmetrical blazers', filterCategory: 'Tailoring'),
        VaultLinkItem(title: 'Silk & Column Dresses', subtitle: 'Bias-cut 30-momme silk', filterCategory: 'Dresses'),
        VaultLinkItem(title: 'Trousers & Skirts', subtitle: 'Wool-silk satin flare', filterCategory: 'Trousers'),
        VaultLinkItem(title: 'Poplin & Drape Tops', subtitle: 'Concealed placket shirting', filterCategory: 'Shirting'),
      ],
    ),
    VaultSectionModel(
      heading: 'ACCESSORIES & OBJECTS',
      items: [
        VaultLinkItem(title: 'Architectural Bags', subtitle: 'Vegetable-tanned calfskin', filterCategory: 'Leather Goods'),
        VaultLinkItem(title: 'Atelier Footwear', subtitle: 'Sculptural leather silhouettes', filterCategory: 'Footwear'),
      ],
    ),
    VaultSectionModel(
      heading: 'CAPSULES',
      items: [
        VaultLinkItem(title: 'FORM & DRAPE', subtitle: 'Fluid silhouette study', filterCollection: 'SS26 DROP 01'),
        VaultLinkItem(title: 'ATELIER EXCLUSIVE', subtitle: 'Limited numbered run', filterCollection: 'EDITION // SS26'),
      ],
    ),
  ];

  static const List<VaultSectionModel> collectionSections = [
    VaultSectionModel(
      heading: 'BY CONCEPT',
      items: [
        VaultLinkItem(title: 'MONOLITH', subtitle: 'Architectural minimalism in obsidian & stone', filterCollection: 'VAUNHK CORE'),
        VaultLinkItem(title: 'FORM & DRAPE', subtitle: 'Tension between structured shoulders and fluid silk', filterCollection: 'SS26 DROP 01'),
        VaultLinkItem(title: 'SHADOW', subtitle: 'Heavyweight winterized tailoring', filterCollection: 'EDITION // SS26'),
      ],
    ),
    VaultSectionModel(
      heading: 'BY EDITION',
      items: [
        VaultLinkItem(title: 'EDITION // SS26 DROP 01', subtitle: 'Spring / Summer Flagship Allocation', filterCollection: 'EDITION // SS26'),
        VaultLinkItem(title: 'LIMITED TO 100 ARCHIVE', subtitle: 'Numbered collector pieces', filterCollection: 'LIMITED ARCHIVE'),
      ],
    ),
    VaultSectionModel(
      heading: 'BY FABRIC & PROVENANCE',
      items: [
        VaultLinkItem(title: 'Biella Cashmere & Silk', subtitle: 'Fine 18gg knitwear provenance', filterCategory: 'Knitwear'),
        VaultLinkItem(title: 'Kojima High-Density Gabardine', subtitle: 'Weather-resistant organic cotton', filterCategory: 'Outerwear'),
        VaultLinkItem(title: 'French Box Calfskin', subtitle: 'Hand-burnished leather objects', filterCategory: 'Leather Goods'),
      ],
    ),
  ];

  static const List<LookbookModel> lookbooks = [
    LookbookModel(
      id: 'lb-01',
      lookNumber: 'LOOK 01',
      title: 'MONOLITH STUDY IN OBSIDIAN',
      season: 'SS26 // CAMPAIGN',
      imageAsset: AppImages.lookbook01,
      notes: 'Cashmere-silk 18gg knitwear layered over satin-piped wool flare trousers.',
      productIds: ['vh-001', 'vh-002', 'vh-009', 'vh-012'],
    ),
    LookbookModel(
      id: 'lb-02',
      lookNumber: 'LOOK 02',
      title: 'COGNAC SUEDE PROPORTION',
      season: 'SS26 // CAMPAIGN',
      imageAsset: AppImages.lookbook02,
      notes: 'Cropped split calfskin desert jacket grounded by Kojima selvedge pleats.',
      productIds: ['vh-003', 'vh-007', 'vh-008', 'vh-012'],
    ),
    LookbookModel(
      id: 'lb-03',
      lookNumber: 'LOOK 03',
      title: 'STORM GABARDINE DRAPE',
      season: 'SS26 // CAMPAIGN',
      imageAsset: AppImages.lookbook03,
      notes: 'Olive drab 3-ply cotton trench worn over bias-draped Como silk.',
      productIds: ['vh-004', 'vh-010', 'vh-009', 'vh-008'],
    ),
    LookbookModel(
      id: 'lb-04',
      lookNumber: 'LOOK 04',
      title: 'ASYMMETRIC CANVAS TAILORING',
      season: 'SS26 // CAMPAIGN',
      imageAsset: AppImages.lookbook04,
      notes: 'Double-breasted charcoal blazer paired with fluid wool-silk flare tailoring.',
      productIds: ['vh-005', 'vh-002', 'vh-008', 'vh-009'],
    ),
    LookbookModel(id: 'lb-05', lookNumber: 'LOOK 05', title: 'DEEP MOSS CAR COAT', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook05, notes: 'Boiled Melton wool car coat with tonal knitwear layering.', productIds: ['vh-006', 'vh-001', 'vh-007', 'vh-012']),
    LookbookModel(id: 'lb-06', lookNumber: 'LOOK 06', title: 'OPTIC POPLIN SILHOUETTE', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook06, notes: 'Concealed placket Egyptian poplin paired with structured wool trousers.', productIds: ['vh-008', 'vh-002', 'vh-009', 'vh-005']),
    LookbookModel(id: 'lb-07', lookNumber: 'LOOK 07', title: 'COMO SILK GEORGETTE', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook07, notes: 'Sand-toned architectural column drape paired with matte leather satchel.', productIds: ['vh-010', 'vh-009', 'vh-004', 'vh-008']),
    LookbookModel(id: 'lb-08', lookNumber: 'LOOK 08', title: 'BOXY CHESTNUT SUEDE', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook08, notes: 'Textural contrast of split calfskin against smooth merino rib.', productIds: ['vh-003', 'vh-011', 'vh-007', 'vh-012']),
    LookbookModel(id: 'lb-09', lookNumber: 'LOOK 09', title: 'NOCTURNE BLAZER', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook09, notes: 'Sharp shoulder line offset by fluid trouser pooling.', productIds: ['vh-005', 'vh-002', 'vh-001', 'vh-009']),
    LookbookModel(id: 'lb-10', lookNumber: 'LOOK 10', title: 'KOJIMA TWILL PLEAT', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook10, notes: 'Shuttle-loomed trouser silhouette anchored by Goodyear-welted Chelsea boot.', productIds: ['vh-007', 'vh-012', 'vh-008', 'vh-006']),
    LookbookModel(id: 'lb-11', lookNumber: 'LOOK 11', title: 'OLIVE STORM BARRIER', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook11, notes: 'Raglan sleeve mobility with belted storm-shield tailoring.', productIds: ['vh-004', 'vh-001', 'vh-002', 'vh-009']),
    LookbookModel(id: 'lb-12', lookNumber: 'LOOK 12', title: 'BIELLA KNIT ARCHITECTURE', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook12, notes: 'Minimalist V-neck knitwear worn against raw stone surfaces.', productIds: ['vh-001', 'vh-007', 'vh-012', 'vh-009']),
    LookbookModel(id: 'lb-13', lookNumber: 'LOOK 13', title: 'MILANO FUNNEL COLLAR', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook13, notes: 'Compression knit structure framed beneath boiled wool outerwear.', productIds: ['vh-011', 'vh-006', 'vh-007', 'vh-012']),
    LookbookModel(id: 'lb-14', lookNumber: 'LOOK 14', title: 'ATELIER SATCHEL STUDY', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook14, notes: 'Vegetable-tanned French calfskin carryall against optic poplin.', productIds: ['vh-009', 'vh-008', 'vh-005', 'vh-002']),
    LookbookModel(id: 'lb-15', lookNumber: 'LOOK 15', title: 'MELTON COAT IN SLATE', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook15, notes: 'Hand-felled unlined coat construction built for transitional climates.', productIds: ['vh-006', 'vh-008', 'vh-007', 'vh-012']),
    LookbookModel(id: 'lb-16', lookNumber: 'LOOK 16', title: 'BIAS COLUMN DRAPE', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook16, notes: 'Architectural fluidity in double-georgette Como silk.', productIds: ['vh-010', 'vh-004', 'vh-009', 'vh-002']),
    LookbookModel(id: 'lb-17', lookNumber: 'LOOK 17', title: 'CHISEL TOE MONOLITH', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook17, notes: 'Commando lug outsole grounded beneath tailored wool-silk flares.', productIds: ['vh-012', 'vh-002', 'vh-005', 'vh-001']),
    LookbookModel(id: 'lb-18', lookNumber: 'LOOK 18', title: 'EDITION FINALE // SS26', season: 'SS26 // CAMPAIGN', imageAsset: AppImages.lookbook18, notes: 'Closing study uniting suede outerwear, fine cashmere, and French calfskin.', productIds: ['vh-003', 'vh-001', 'vh-009', 'vh-007']),
  ];
}
