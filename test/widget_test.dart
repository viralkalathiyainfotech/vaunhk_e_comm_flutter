import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:vaunhk_e_comm_flutter/app/core/localization/app_translations.dart';
import 'package:vaunhk_e_comm_flutter/app/core/theme/app_theme.dart';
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
}
