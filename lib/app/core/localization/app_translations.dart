import 'package:get/get.dart';

/// Localization keys and translations supporting VAUNHK EN-CA / FR-CA locales.
class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'app_name': 'VAUNHK',
          'home': 'Home',
          'vault': 'Vault',
          'search': 'Search',
          'cart': 'Cart',
          'settings': 'Settings',
          'add_to_bag': 'Add to bag',
          'checkout_now': 'Checkout now',
          'secure_checkout': 'Secure checkout',
          'order_summary': 'Order summary',
          'empty_cart_title': 'Your bag is empty',
          'empty_wishlist_title': 'Your wishlist is empty',
          'apply': 'Apply',
          'save_changes': 'Save changes',
          'log_out': 'Log out',
        },
        'fr_CA': {
          'app_name': 'VAUNHK',
          'home': 'Accueil',
          'vault': 'Coffre',
          'search': 'Rechercher',
          'cart': 'Panier',
          'settings': 'Paramètres',
          'add_to_bag': 'Ajouter au panier',
          'checkout_now': 'Commander',
          'secure_checkout': 'Paiement sécurisé',
          'order_summary': 'Résumé de commande',
          'empty_cart_title': 'Votre panier est vide',
          'empty_wishlist_title': 'Votre liste est vide',
          'apply': 'Appliquer',
          'save_changes': 'Enregistrer',
          'log_out': 'Déconnexion',
        },
      };
}
