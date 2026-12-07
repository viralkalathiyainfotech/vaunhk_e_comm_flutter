import 'package:flutter/material.dart';

/// Product badge variants matching Figma `ProductCardTag`.
enum ProductBadgeType {
  none,
  vaunhkCore,
  newSeason,
  sellingFast,
  ss26Drop01,
  atelierExclusive,
  editorialPick,
  limitedTo100,
}

/// Color swatch variant for a product.
class ProductColorVariant {
  const ProductColorVariant({
    required this.name,
    required this.color,
    this.imageAsset,
    this.inStock = true,
  });

  final String name;
  final Color color;
  final String? imageAsset;
  final bool inStock;
}

/// Primary VAUNHK catalog item entity.
class ProductModel {
  const ProductModel({
    required this.id,
    required this.collection,
    required this.title,
    required this.priceCad,
    required this.images,
    this.badge = ProductBadgeType.none,
    this.badges = const [],
    this.gender = 'Unisex',
    this.category = 'Outerwear',
    this.sartorialLine = 'MONOLITH',
    this.capsuleEdition = 'EDITION // SS26',
    this.textileProvenance = 'Loro Piana Wool',
    this.colorVariants = const [],
    this.sizes = const ['XS', 'S', 'M', 'L', 'XL'],
    this.unavailableSizes = const [],
    this.fitNote = 'Architectural relaxed cut. Take your usual size.',
    this.description = '',
    this.fabricDetails = const [],
    this.careInstructions = const [],
    this.isAvailable = true,
    this.isTrending = false,
    this.isNewArrival = false,
    this.isWishlisted = false,
    this.releaseOrder = 1,
    this.popularityScore = 100,
  });

  final String id;
  final String collection;
  final String title;
  final double priceCad;
  final List<String> images;
  final ProductBadgeType badge;
  final List<ProductBadgeType> badges;
  final String gender;
  final String category;
  final String sartorialLine;
  final String capsuleEdition;
  final String textileProvenance;
  final List<ProductColorVariant> colorVariants;
  final List<String> sizes;
  final List<String> unavailableSizes;
  final String fitNote;
  final String description;
  final List<String> fabricDetails;
  final List<String> careInstructions;
  final bool isAvailable;
  final bool isTrending;
  final bool isNewArrival;
  final bool isWishlisted;
  final int releaseOrder;
  final int popularityScore;

  String get primaryImage => images.first;

  List<ProductBadgeType> get effectiveBadges {
    if (badges.isNotEmpty) return badges;
    if (badge != ProductBadgeType.none) return [badge];
    return const [];
  }

  ProductModel copyWith({
    bool? isWishlisted,
    bool? isAvailable,
  }) {
    return ProductModel(
      id: id,
      collection: collection,
      title: title,
      priceCad: priceCad,
      images: images,
      badge: badge,
      badges: badges,
      gender: gender,
      category: category,
      sartorialLine: sartorialLine,
      capsuleEdition: capsuleEdition,
      textileProvenance: textileProvenance,
      colorVariants: colorVariants,
      sizes: sizes,
      unavailableSizes: unavailableSizes,
      fitNote: fitNote,
      description: description,
      fabricDetails: fabricDetails,
      careInstructions: careInstructions,
      isAvailable: isAvailable ?? this.isAvailable,
      isTrending: isTrending,
      isNewArrival: isNewArrival,
      isWishlisted: isWishlisted ?? this.isWishlisted,
      releaseOrder: releaseOrder,
      popularityScore: popularityScore,
    );
  }
}
