import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vaunhk_e_comm_flutter/app/core/constants/app_colors.dart';
import 'package:vaunhk_e_comm_flutter/app/core/localization/app_translations.dart';
import 'package:vaunhk_e_comm_flutter/app/core/theme/app_theme.dart';
import 'package:vaunhk_e_comm_flutter/app/modules/account/controllers/account_controller.dart';
import 'package:vaunhk_e_comm_flutter/app/modules/account/widgets/profile_photo_sheet.dart';
import 'package:vaunhk_e_comm_flutter/app/modules/cart/controllers/cart_controller.dart';
import 'package:vaunhk_e_comm_flutter/app/routes/app_pages.dart';
import 'package:vaunhk_e_comm_flutter/app/routes/app_routes.dart';
import 'package:vaunhk_e_comm_flutter/main.dart';

Widget _buildTestApp({
  required String initialRoute,
  Size viewport = const Size(440, 956),
}) {
  return MediaQuery(
    data: MediaQueryData(size: viewport),
    child: GetMaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      translations: AppTranslations(),
      locale: const Locale('en', 'US'),
      initialBinding: InitialBinding(),
      initialRoute: initialRoute,
      getPages: AppPages.routes,
    ),
  );
}

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Splash -> Onboarding -> Sign In -> OTP transitions cleanly', (
    tester,
  ) async {
    await tester.pumpWidget(const VaunhkApp());
    expect(find.text('SARTORIAL ARCHITECTURE // SS26'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();
    expect(find.text('Discover Your Signature Style'), findsOneWidget);

    await tester.tap(find.text('SKIP'));
    await tester.pumpAndSettle();
    expect(find.text('WELCOME TO VAUNHK'), findsOneWidget);
    expect(find.text('SEND OTP'), findsOneWidget);

    await tester.tap(find.text('SEND OTP'));
    await tester.pumpAndSettle();
    expect(find.text('Verify Your\nNumber'), findsOneWidget);
    expect(find.text('VERIFY'), findsOneWidget);
  });

  testWidgets(
    'MainShell renders Home, Vault, Search, Cart, and Settings cleanly on 360px mobile',
    (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        _buildTestApp(
          initialRoute: Routes.mainShell,
          viewport: const Size(360, 780),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('RADICAL PRECISION.\nTIMELESS LUXURY.'), findsOneWidget);
      expect(find.text('EXPLORE DROP'), findsOneWidget);

      await tester.tap(find.text('VAULT'));
      await tester.pumpAndSettle();
      expect(find.text('COLLECTIONS'), findsOneWidget);

      await tester.tap(find.text('SEARCH'));
      await tester.pumpAndSettle();
      expect(find.text('POPULAR SEARCHES'), findsOneWidget);

      await tester.tap(find.text('CART'));
      await tester.pumpAndSettle();
      expect(find.text('My Cart'), findsOneWidget);
      expect(find.text('PROCEED TO CHECKOUT'), findsOneWidget);

      // Apply FLAT150 promo code cleanly
      final cartCtrl = Get.find<CartController>();
      cartCtrl.promoTextController.text = 'FLAT150';
      cartCtrl.applyPromoCode();
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(cartCtrl.discountCad, 150.0);

      await tester.tap(find.text('PROFILE'));
      await tester.pumpAndSettle();
      expect(find.text('Alexandra Morgan'), findsOneWidget);
      expect(find.text('SETTINGS'), findsOneWidget);

      await tester.ensureVisible(find.text('Settings'));
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      expect(find.text('Order Updates'), findsOneWidget);
    },
  );

  testWidgets('Catalog PLP renders cleanly on 1100px desktop', (tester) async {
    tester.view.physicalSize = const Size(1100, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.catalog,
        viewport: const Size(1100, 900),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('FILTER'), findsOneWidget);
    expect(find.text('SORT BY'), findsOneWidget);
  });

  testWidgets('Product Detail renders cleanly on 440px viewport', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(440, 956);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(initialRoute: Routes.productDetail),
    );
    await tester.pumpAndSettle();
    expect(find.text('CHECKOUT'), findsOneWidget);
    expect(find.text('ADD TO BAG'), findsOneWidget);
  });

  testWidgets('Orders renders cleanly on 440px viewport', (tester) async {
    tester.view.physicalSize = const Size(440, 956);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(initialRoute: Routes.orders),
    );
    await tester.pumpAndSettle();
    expect(find.text('#VH-10428'), findsOneWidget);
    expect(find.text('TRACK ORDER'), findsOneWidget);
  });

  testWidgets('Lookbook Detail renders cleanly with zero overflow on 392px mobile', (tester) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.lookbookDetail,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Lookbook'), findsOneWidget);
  });

  testWidgets('Vault Category renders cleanly without subtitles on 392px mobile', (tester) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.vaultCategory,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('READY TO WEAR'), findsOneWidget);
    expect(find.text('Trench, suede & Melton wool'), findsNothing);
  });

  testWidgets('Filter page opens from PLP, expands groups, filters and returns cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.catalog,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('FILTER'));
    await tester.pumpAndSettle();

    expect(find.text('SARTORIAL LINE & FIT'), findsOneWidget);
    expect(find.text('MONOCHROMATIC PALETTE'), findsOneWidget);
    expect(find.text('ALLOCATION STATUS'), findsOneWidget);

    await tester.tap(find.text('SARTORIAL LINE & FIT'));
    await tester.pumpAndSettle();

    final optionFinder = find.byWidgetPredicate(
      (w) => w is RichText && w.text.toPlainText().contains('Sartorial Men'),
    );
    expect(optionFinder, findsOneWidget);
    await tester.tap(optionFinder);
    await tester.pumpAndSettle();

    final viewArtifactsFinder = find.textContaining('ARTIFACTS');
    expect(viewArtifactsFinder, findsOneWidget);
    await tester.tap(viewArtifactsFinder);
    await tester.pumpAndSettle();

    expect(find.text('SORT BY'), findsOneWidget);
  });

  testWidgets('Product Gallery renders studio layout with arrows and thumbnails on 392px mobile', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.productGallery,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(PageView), findsOneWidget);
    expect(find.byType(InteractiveViewer), findsOneWidget);
  });

  testWidgets('Sort By bottom sheet opens with Short By header and uppercase options', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.catalog,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('SORT BY'));
    await tester.pumpAndSettle();

    expect(find.text('Short By'), findsOneWidget);
    expect(find.text('FEATURED'), findsOneWidget);
    expect(find.text('BEST SELLING'), findsOneWidget);
    expect(find.text('DATE, NEW TO OLD'), findsOneWidget);

    await tester.tap(find.text('BEST SELLING'));
    await tester.pumpAndSettle();

    expect(find.text('Short By'), findsNothing);
  });

  testWidgets('Description screen opens from Product Detail cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.productDescription,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Description'), findsOneWidget);
    expect(find.textContaining('Product code'), findsOneWidget);
  });

  testWidgets('Size guide screen renders conversion chart and highlight row cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.productSizeGuide,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Size guide'), findsOneWidget);
    expect(find.text('IT'), findsOneWidget);
    expect(find.text('INT'), findsOneWidget);
    expect(find.text('2XL'), findsOneWidget);
    expect(
      find.text('REGULAR FIT: WE RECOMMEND TAKING YOUR USUAL SIZE.'),
      findsOneWidget,
    );
  });

  testWidgets('Shipping & Delivery screen renders sections and Returns link cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.productShipping,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Shipping & Delivery'), findsOneWidget);
    expect(find.text('Standard shipping'), findsOneWidget);
    expect(find.text('In-store pickup'), findsOneWidget);
    expect(find.text('Returns'), findsOneWidget);
  });

  testWidgets('Product Care and Composition screen renders care guidelines cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.productCare,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Product Care and Composition'), findsOneWidget);
    expect(find.text('DO NOT WASH'), findsOneWidget);
    expect(find.text('DO NOT BLEACH'), findsOneWidget);
    expect(find.textContaining('FABRIC:'), findsOneWidget);
  });

  testWidgets('Discount APPLY text uses Figma muted color when empty and updates cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.orderSummary,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    final applyWidget = tester.widget<Text>(find.text('APPLY'));
    expect(applyWidget.style?.color, AppColors.textMuted);

    await tester.enterText(find.byType(TextField).first, 'FLAT150');
    await tester.pumpAndSettle();

    final activeApply = tester.widget<Text>(find.text('APPLY'));
    expect(activeApply.style?.color, AppColors.brandPrimary);
  });

  testWidgets('Shipping Address bottom sheet renders Figma cards, EDIT, and SAVE CHANGES', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.orderSummary,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('CHANGE'));
    await tester.pumpAndSettle();

    expect(find.text('Shipping Address'), findsOneWidget);
    expect(
      find.text('Select a saved address or add a new one for this order.'),
      findsOneWidget,
    );
    expect(find.text('EDIT'), findsWidgets);
    expect(find.text('Add new shipping address'), findsOneWidget);
    expect(find.text('SAVE CHANGES'), findsOneWidget);
  });

  testWidgets('Add new shipping address screen renders all 7 Figma fields cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.addAddress,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Add new shipping address'), findsOneWidget);
    expect(find.text('First Name'), findsOneWidget);
    expect(find.text('Last Name'), findsOneWidget);
    expect(find.text('Street address'), findsOneWidget);
    expect(find.text('Apartment, suite, etc.'), findsOneWidget);
    expect(find.text('Postal Code'), findsOneWidget);
    expect(find.text('City'), findsOneWidget);
    expect(find.text('Country / region'), findsOneWidget);
    expect(find.text('CANCEL'), findsOneWidget);
    expect(find.text('SAVE ADDRESS'), findsOneWidget);
  });

  testWidgets('Checkout renders all Figma sections cleanly on 392px mobile', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.checkout,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('Delivery Address'), findsOneWidget);
    expect(find.text('Order summary'), findsOneWidget);
    expect(find.text('Payment Method'), findsOneWidget);
    expect(find.text('Add Card'), findsOneWidget);
    expect(find.text('Ready to place your order?'), findsOneWidget);
    expect(find.textContaining('PLACE ORDER'), findsOneWidget);
  });

  testWidgets('My Account edit screen and Change Email Address bottom sheet match Figma on 392px mobile', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.editAccount,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('My Account'), findsOneWidget);
    expect(find.text('Alexandra Morgan'), findsOneWidget);
    expect(find.text('Your Vaunhk account'), findsOneWidget);
    expect(find.text('First Name'), findsOneWidget);
    expect(find.text('Last Name'), findsOneWidget);
    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Change email address'), findsOneWidget);
    expect(find.text('Gender'), findsOneWidget);
    expect(find.text('Date of Birth'), findsOneWidget);
    expect(find.text('SAVE CHANGES'), findsOneWidget);

    await tester.tap(find.text('Change email address'));
    await tester.pumpAndSettle();

    expect(find.text('Change Email Address'), findsOneWidget);
    expect(find.text('New email address'), findsOneWidget);

    await tester.enterText(
      find.byType(TextField).last,
      'alexandra.new@vaunhk.com',
    );
    await tester.tap(find.text('SAVE CHANGES').last);
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.text('Verification code'), findsOneWidget);
    expect(find.text('Resend Code'), findsOneWidget);
    expect(find.text('VERIFY'), findsOneWidget);

    Get.find<AccountController>().stopResendTimer();
  });

  testWidgets('ChangeEmailSheet stays free of extra keyboard gap and clear of status bar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    tester.view.padding = const FakeViewPadding(top: 44);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetViewInsets();
      tester.view.resetPadding();
    });

    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        translations: AppTranslations(),
        locale: const Locale('en', 'US'),
        initialBinding: InitialBinding(),
        initialRoute: Routes.editAccount,
        getPages: AppPages.routes,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Change email address'));
    await tester.pumpAndSettle();

    // Open keyboard while sheet is open.
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();

    final titleTop = tester.getTopLeft(find.text('Change Email Address')).dy;
    expect(titleTop, greaterThanOrEqualTo(44.0));

    final ctaBottom = tester.getBottomLeft(find.text('SAVE CHANGES').last).dy;
    // Sheet sits right above the 300px keyboard (max y = 544) with zero double-inset gap.
    expect(ctaBottom, lessThanOrEqualTo(544.0));

    await tester.enterText(
      find.byType(TextField).last,
      'admin@gmail.com',
    );
    await tester.tap(find.text('SAVE CHANGES').last);
    await tester.pump(const Duration(milliseconds: 250));

    expect(tester.getTopLeft(find.text('Change Email Address')).dy, greaterThanOrEqualTo(44.0));
    expect(tester.getBottomLeft(find.text('VERIFY')).dy, lessThanOrEqualTo(544.0));

    Get.find<AccountController>().stopResendTimer();
  });

  testWidgets('Profile photo upload sheet opens, applies Atelier portrait, and removes cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(392, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      _buildTestApp(
        initialRoute: Routes.editAccount,
        viewport: const Size(392, 844),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(ProfileAvatar));
    await tester.pumpAndSettle();

    expect(find.text('Profile Photo'), findsOneWidget);
    expect(find.text('Choose from Gallery'), findsOneWidget);
    expect(find.text('Take a Photo'), findsOneWidget);
    expect(find.text('ATELIER PORTRAITS'), findsOneWidget);

    await tester.tap(find.byType(ClipOval).first);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 4));

    await tester.tap(find.byType(ProfileAvatar));
    await tester.pumpAndSettle();
    expect(find.text('Remove Current Photo'), findsOneWidget);

    await tester.tap(find.text('Take a Photo'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('TAKE PROFILE PHOTO'), findsOneWidget);
  });
}
