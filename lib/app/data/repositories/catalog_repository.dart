import '../models/category_model.dart';
import '../models/filter_options_model.dart';
import '../models/lookbook_model.dart';
import '../models/product_model.dart';
import '../providers/local_data_provider.dart';
import '../static_data/vault_static_data.dart';

/// Handles product querying, filtering, sorting, wishlist toggling, and Vault/Lookbook feeds.
class CatalogRepository {
  CatalogRepository(this._provider);

  final LocalDataProvider _provider;

  List<ProductModel> fetchAllProducts() => _provider.getProducts();

  ProductModel? fetchProductById(String id) => _provider.getProductById(id);

  void toggleWishlist(String productId) => _provider.toggleWishlist(productId);

  List<ProductModel> fetchWishlistProducts() =>
      _provider.getProducts().where((p) => p.isWishlisted).toList();

  List<CategoryModel> fetchVaultCategories() => _provider.getVaultCategories();

  List<CategoryModel> fetchHomeTaxonomy() => _provider.getHomeTaxonomy();

  List<VaultSectionModel> fetchVaultSections(String sectionKey) {
    switch (sectionKey.toLowerCase()) {
      case 'men':
        return VaultStaticData.menSections;
      case 'women':
        return VaultStaticData.womenSections;
      case 'collections':
      default:
        return VaultStaticData.collectionSections;
    }
  }

  List<LookbookModel> fetchLookbooks() => _provider.getLookbooks();

  List<FilterGroup> fetchFilterGroups() => _provider.getFilterGroups();

  List<ProductModel> queryProducts({
    String searchQuery = '',
    FilterOptionsModel filters = const FilterOptionsModel(),
    SortOption sort = SortOption.featured,
  }) {
    final q = searchQuery.trim().toLowerCase();
    final filtered = _provider.getProducts().where((product) {
      if (q.isNotEmpty) {
        final matchesQuery = product.title.toLowerCase().contains(q) ||
            product.collection.toLowerCase().contains(q) ||
            product.category.toLowerCase().contains(q) ||
            product.textileProvenance.toLowerCase().contains(q);
        if (!matchesQuery) return false;
      }

      if (filters.genderFilter != null &&
          filters.genderFilter!.isNotEmpty &&
          product.gender.toLowerCase() != filters.genderFilter!.toLowerCase() &&
          product.gender != 'Unisex') {
        return false;
      }

      if (filters.selectedSartorialLines.isNotEmpty) {
        final matchLine = filters.selectedSartorialLines.any((sel) {
          if (sel == 'Sartorial Men') return product.gender == 'Men';
          if (sel == 'La Donna') return product.gender == 'Women';
          if (sel.startsWith('Fluid')) return product.gender == 'Unisex';
          return product.sartorialLine == sel;
        });
        if (!matchLine) return false;
      }

      if (filters.selectedCategories.isNotEmpty) {
        final matchCat = filters.selectedCategories.any((sel) {
          final lower = sel.toLowerCase();
          final pCat = product.category.toLowerCase();
          if (lower.contains(pCat)) return true;
          if (lower.contains('leather') && pCat.contains('leather')) return true;
          return product.category == sel;
        });
        if (!matchCat) return false;
      }

      if (filters.selectedSizes.isNotEmpty) {
        final matchSize = filters.selectedSizes.any((sel) {
          if (sel.startsWith('FREE SIZE')) {
            return product.sizes.contains('FREE SIZE') ||
                product.sizes.contains('ONE SIZE');
          }
          return product.sizes.contains(sel);
        });
        if (!matchSize) return false;
      }

      if (filters.selectedCapsules.isNotEmpty) {
        final matchCap = filters.selectedCapsules.any((sel) {
          final up = sel.toUpperCase();
          return up.contains(product.sartorialLine.toUpperCase()) ||
              up.contains(product.capsuleEdition.toUpperCase()) ||
              (up.contains('NEW SEASON') && product.isNewArrival);
        });
        if (!matchCap) return false;
      }

      if (filters.selectedTextiles.isNotEmpty) {
        final matchTex = filters.selectedTextiles.any((sel) {
          final lower = sel.toLowerCase();
          final pTex = product.textileProvenance.toLowerCase();
          return lower.contains(pTex) ||
              pTex.contains(lower.split(' ').last) ||
              lower.split(' ').any((w) => w.length > 3 && pTex.contains(w));
        });
        if (!matchTex) return false;
      }

      if (filters.selectedColors.isNotEmpty) {
        final hasColor = product.colorVariants.any(
          (c) => filters.selectedColors.any((sel) {
            final tokens = sel.toLowerCase().split(RegExp(r'[\s/]+'));
            return c.name.toLowerCase().contains(sel.toLowerCase()) ||
                tokens.any((t) => t.length > 3 && c.name.toLowerCase().contains(t));
          }),
        );
        if (!hasColor) return false;
      }

      if (filters.selectedAllocationStatuses.isNotEmpty &&
          filters.selectedAllocationStatuses.any(
            (s) => s.startsWith('Immediate Dispatch'),
          ) &&
          !product.isAvailable) {
        return false;
      }

      return true;
    }).toList();

    switch (sort) {
      case SortOption.featured:
      case SortOption.mostRelevant:
        filtered.sort((a, b) => a.releaseOrder.compareTo(b.releaseOrder));
      case SortOption.bestSelling:
        filtered.sort((a, b) => b.popularityScore.compareTo(a.popularityScore));
      case SortOption.alphaAsc:
        filtered.sort((a, b) => a.title.compareTo(b.title));
      case SortOption.alphaDesc:
        filtered.sort((a, b) => b.title.compareTo(a.title));
      case SortOption.priceLowToHigh:
        filtered.sort((a, b) => a.priceCad.compareTo(b.priceCad));
      case SortOption.priceHighToLow:
        filtered.sort((a, b) => b.priceCad.compareTo(a.priceCad));
      case SortOption.dateOldToNew:
        filtered.sort((a, b) => b.releaseOrder.compareTo(a.releaseOrder));
      case SortOption.dateNewToOld:
        filtered.sort((a, b) => a.releaseOrder.compareTo(b.releaseOrder));
    }

    return filtered;
  }
}
