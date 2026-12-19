import 'package:ecocycle_company/features/login/controller/login_controller.dart';
import 'package:ecocycle_company/features/login/widgets/social_login_row.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late LoginController controller;

  setUp(() {
    Get.testMode = true;
    controller = LoginController(loginDelay: Duration.zero);
  });

  tearDown(() {
    controller.onClose();
    Get.reset();
  });

  group('LoginController validation', () {
    test('validateEmailOrPhone rejects empty and malformed inputs', () {
      expect(controller.validateEmailOrPhone(''), isNotNull);
      expect(controller.validateEmailOrPhone('   '), isNotNull);
      expect(controller.validateEmailOrPhone('user@'), isNotNull);
      expect(controller.validateEmailOrPhone('123'), isNotNull);
    });

    test('validateEmailOrPhone accepts valid emails and phone numbers', () {
      expect(controller.validateEmailOrPhone('user@ecocycle.com'), isNull);
      expect(controller.validateEmailOrPhone('+1 555-123-4567'), isNull);
      expect(controller.validateEmailOrPhone('9876543210'), isNull);
    });

    test('validatePassword enforces presence and minimum length', () {
      expect(controller.validatePassword(''), isNotNull);
      expect(controller.validatePassword('12345'), isNotNull);
      expect(controller.validatePassword('123456'), isNull);
    });
  });

  group('LoginController state transitions', () {
    test('togglePasswordVisibility flips obscure state', () {
      expect(controller.isPasswordObscured.value, isTrue);
      controller.togglePasswordVisibility();
      expect(controller.isPasswordObscured.value, isFalse);
      controller.togglePasswordVisibility();
      expect(controller.isPasswordObscured.value, isTrue);
    });

    test('secondary actions record expected messages', () {
      controller.onForgotPassword();
      expect(controller.lastActionMessage.value, 'Forgot Password tapped');

      controller.onSocialLogin(SocialLoginProvider.google);
      expect(controller.lastActionMessage.value, 'Continue with Google');

      controller.onSocialLogin(SocialLoginProvider.apple);
      expect(controller.lastActionMessage.value, 'Continue with Apple');

      controller.onSocialLogin(SocialLoginProvider.github);
      expect(controller.lastActionMessage.value, 'Continue with GitHub');

      controller.onSignUp();
      expect(controller.lastActionMessage.value, 'Sign up tapped');
    });
  });
}
