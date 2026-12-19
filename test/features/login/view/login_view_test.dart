import 'dart:async';

import 'package:ecocycle_company/core/routes/app_pages.dart';
import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/features/login/controller/login_controller.dart';
import 'package:ecocycle_company/features/login/view/login_view.dart';
import 'package:ecocycle_company/features/login/widgets/cosmic_planet_illustration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  Widget buildLoginTestApp({
    LoginController? controller,
    Size screenSize = const Size(390, 844),
  }) {
    if (controller != null) {
      Get.put<LoginController>(controller);
    }
    return MediaQuery(
      data: MediaQueryData(size: screenSize),
      child: GetMaterialApp(
        initialRoute: AppRoutes.login,
        getPages: controller != null
            ? [
                GetPage<void>(
                  name: AppRoutes.login,
                  page: LoginView.new,
                ),
              ]
            : AppPages.pages,
      ),
    );
  }

  testWidgets('renders all login screen sections without overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(buildLoginTestApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome\nBack!'), findsOneWidget);
    expect(find.text('Sign in to your account'), findsOneWidget);
    expect(find.byType(CosmicPlanetIllustration), findsOneWidget);
    expect(find.text('Email or Phone'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('or continue with'), findsOneWidget);
    expect(find.bySemanticsLabel('Continue with Google'), findsOneWidget);
    expect(find.bySemanticsLabel('Continue with Apple'), findsOneWidget);
    expect(find.bySemanticsLabel('Continue with GitHub'), findsOneWidget);
    expect(find.text("Don't have an account? "), findsOneWidget);
    expect(find.text('Sign up'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders cleanly on compact viewport without overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(buildLoginTestApp(screenSize: const Size(320, 568)));
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Sign up'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('toggles password visibility when eye icon is tapped', (
    tester,
  ) async {
    await tester.pumpWidget(buildLoginTestApp());
    await tester.pumpAndSettle();

    final passwordEditableFinder = find.descendant(
      of: find.widgetWithText(TextFormField, 'Password'),
      matching: find.byType(EditableText),
    );

    expect(tester.widget<EditableText>(passwordEditableFinder).obscureText, isTrue);

    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();

    expect(
      tester.widget<EditableText>(passwordEditableFinder).obscureText,
      isFalse,
    );
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('shows validation errors on empty submit and authenticates valid submit', (
    tester,
  ) async {
    final completer = Completer<void>();
    String? submittedIdentifier;
    String? submittedPassword;

    final controller = LoginController(
      onAuthenticate: (identifier, password) {
        submittedIdentifier = identifier;
        submittedPassword = password;
        return completer.future;
      },
    );

    await tester.pumpWidget(buildLoginTestApp(controller: controller));
    await tester.pumpAndSettle();

    // Submit empty form.
    await tester.tap(find.text('Login'));
    await tester.pump();
    expect(find.text('Please enter your email or phone'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);

    // Fill valid credentials and submit.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email or Phone'),
      '  abhilash@ecocycle.com  ',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'secret123',
    );
    await tester.tap(find.text('Login'));
    await tester.pump();

    expect(controller.isLoading.value, isTrue);
    expect(submittedIdentifier, 'abhilash@ecocycle.com');
    expect(submittedPassword, 'secret123');

    completer.complete();
    await tester.pumpAndSettle();

    expect(controller.isLoading.value, isFalse);
    expect(controller.lastActionMessage.value, 'Signed in as abhilash@ecocycle.com');
  });

  testWidgets('splash transitions to login screen after delay', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppRoutes.splash,
        getPages: AppPages.pages,
      ),
    );
    await tester.pump();
    expect(find.text('EcoCycle Company'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.byType(LoginView), findsOneWidget);
    expect(find.text('Welcome\nBack!'), findsOneWidget);
  });
}
