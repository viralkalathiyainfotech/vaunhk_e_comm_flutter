import 'package:get/get.dart';
import '../data/providers/local_data_provider.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/cart_repository.dart';
import '../data/repositories/catalog_repository.dart';
import '../data/repositories/order_repository.dart';
import '../data/repositories/user_repository.dart';
import '../modules/account/bindings/account_binding.dart';
import '../modules/account/controllers/account_controller.dart';
import '../modules/account/views/camera_capture_view.dart';
import '../modules/account/views/edit_account_view.dart';
import '../modules/account/views/my_account_view.dart';
import '../modules/addresses/bindings/addresses_binding.dart';
import '../modules/addresses/views/add_address_view.dart';
import '../modules/addresses/views/addresses_view.dart';
import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/otp_view.dart';
import '../modules/auth/views/sign_in_view.dart';
import '../modules/auth/views/welcome_view.dart';
import '../modules/cart/controllers/cart_controller.dart';
import '../modules/cart/views/checkout_view.dart';
import '../modules/cart/views/order_confirmation_view.dart';
import '../modules/cart/views/order_summary_view.dart';
import '../modules/catalog/bindings/catalog_binding.dart';
import '../modules/catalog/views/filter_view.dart';
import '../modules/catalog/views/product_listing_view.dart';
import '../modules/main_shell/bindings/main_shell_binding.dart';
import '../modules/main_shell/views/main_shell_view.dart';
import '../modules/orders/bindings/orders_binding.dart';
import '../modules/orders/views/order_detail_view.dart';
import '../modules/orders/views/orders_view.dart';
import '../modules/orders/views/refund_status_view.dart';
import '../modules/orders/views/return_details_view.dart';
import '../modules/orders/views/select_cancellation_view.dart';
import '../modules/orders/views/track_order_view.dart';
import '../modules/payments/bindings/payments_binding.dart';
import '../modules/payments/views/payments_view.dart';
import '../modules/product_detail/bindings/product_detail_binding.dart';
import '../modules/product_detail/views/product_care_view.dart';
import '../modules/product_detail/views/product_description_view.dart';
import '../modules/product_detail/views/product_detail_view.dart';
import '../modules/product_detail/views/product_gallery_view.dart';
import '../modules/product_detail/views/product_shipping_view.dart';
import '../modules/product_detail/views/product_size_guide_view.dart';
import '../modules/settings/bindings/settings_binding.dart';
import '../modules/settings/views/faq_view.dart';
import '../modules/settings/views/legal_view.dart';
import '../modules/settings/views/settings_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/onboarding_view.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/vault/bindings/vault_binding.dart';
import '../modules/vault/views/lookbook_detail_view.dart';
import '../modules/vault/views/lookbook_view.dart';
import '../modules/vault/views/vault_category_view.dart';
import '../modules/wishlist/bindings/wishlist_binding.dart';
import '../modules/wishlist/views/wishlist_view.dart';
import 'app_routes.dart';

/// Root dependency injection registered at application boot.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    final provider = Get.put<LocalDataProvider>(
      LocalDataProvider(),
      permanent: true,
    );
    final authRepo =
        Get.put<AuthRepository>(AuthRepository(provider), permanent: true);
    Get.put<CatalogRepository>(CatalogRepository(provider), permanent: true);
    final cartRepo =
        Get.put<CartRepository>(CartRepository(provider), permanent: true);
    final orderRepo =
        Get.put<OrderRepository>(OrderRepository(provider), permanent: true);
    final userRepo =
        Get.put<UserRepository>(UserRepository(provider), permanent: true);

    Get.put<CartController>(
      CartController(cartRepo, userRepo, orderRepo),
      permanent: true,
    );
    Get.put<AccountController>(
      AccountController(userRepo, authRepo),
      permanent: true,
    );
  }
}

/// Centralized GetX named route table connecting every Figma screen cleanly.
abstract final class AppPages {
  static const initial = Routes.splash;

  static final List<GetPage<dynamic>> routes = [
    GetPage(
      name: Routes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.onboarding,
      page: () => const OnboardingView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.signIn,
      page: () => const SignInView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.otp,
      page: () => const OtpView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.welcome,
      page: () => const WelcomeView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.mainShell,
      page: () => const MainShellView(),
      binding: MainShellBinding(),
    ),
    GetPage(
      name: Routes.vaultCategory,
      page: () => const VaultCategoryView(),
      binding: VaultBinding(),
    ),
    GetPage(
      name: Routes.lookbook,
      page: () => const LookbookView(),
      binding: VaultBinding(),
    ),
    GetPage(
      name: Routes.lookbookDetail,
      page: () => const LookbookDetailView(),
      binding: VaultBinding(),
    ),
    GetPage(
      name: Routes.catalog,
      page: () => const ProductListingView(),
      binding: CatalogBinding(),
    ),
    GetPage(
      name: Routes.filter,
      page: () => const FilterView(),
      binding: CatalogBinding(),
    ),
    GetPage(
      name: Routes.productDetail,
      page: () => const ProductDetailView(),
      binding: ProductDetailBinding(),
    ),
    GetPage(
      name: Routes.productGallery,
      page: () => const ProductGalleryView(),
    ),
    GetPage(
      name: Routes.productDescription,
      page: () => const ProductDescriptionView(),
    ),
    GetPage(
      name: Routes.productSizeGuide,
      page: () => const ProductSizeGuideView(),
    ),
    GetPage(
      name: Routes.productShipping,
      page: () => const ProductShippingView(),
    ),
    GetPage(
      name: Routes.productCare,
      page: () => const ProductCareView(),
    ),
    GetPage(
      name: Routes.wishlist,
      page: () => const WishlistView(),
      binding: WishlistBinding(),
    ),
    GetPage(
      name: Routes.orderSummary,
      page: () => const OrderSummaryView(),
    ),
    GetPage(
      name: Routes.addAddress,
      page: () => const AddAddressView(),
    ),
    GetPage(
      name: Routes.checkout,
      page: () => const CheckoutView(),
    ),
    GetPage(
      name: Routes.orderConfirmation,
      page: () => const OrderConfirmationView(),
    ),
    GetPage(
      name: Routes.myAccount,
      page: () => const MyAccountView(),
      binding: AccountBinding(),
    ),
    GetPage(
      name: Routes.editAccount,
      page: () => const EditAccountView(),
      binding: AccountBinding(),
    ),
    GetPage(
      name: Routes.cameraCapture,
      page: () => const CameraCaptureView(),
      binding: AccountBinding(),
    ),
    GetPage(
      name: Routes.orders,
      page: () => const OrdersView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: Routes.orderDetail,
      page: () => const OrderDetailView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: Routes.trackOrder,
      page: () => const TrackOrderView(),
    ),
    GetPage(
      name: Routes.selectCancellation,
      page: () => const SelectCancellationView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: Routes.returnDetails,
      page: () => const ReturnDetailsView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: Routes.refundStatus,
      page: () => const RefundStatusView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: Routes.addresses,
      page: () => const AddressesView(),
      binding: AddressesBinding(),
    ),
    GetPage(
      name: Routes.payments,
      page: () => const PaymentsView(),
      binding: PaymentsBinding(),
    ),
    GetPage(
      name: Routes.settings,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: Routes.faq,
      page: () => const FaqView(),
    ),
    GetPage(
      name: Routes.legal,
      page: () => const LegalView(),
    ),
  ];
}
