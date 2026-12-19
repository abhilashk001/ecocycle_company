import 'package:ecocycle_company/features/auth/model/company_registration.dart';
import 'package:ecocycle_company/features/auth/service/company_auth_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  late CompanyAuthService service;

  setUp(() {
    Get.testMode = true;
    service = CompanyAuthService();
  });

  tearDown(Get.reset);

  test('submits registration as pending, approves, and grants permanent login access', () {
    final submitResult = service.submitRegistration(
      companyName: 'GreenLoop Industries',
      email: 'Team@GreenLoop.io',
      phone: '+1 555-010-2020',
      registrationNumber: 'ECO-2026-99',
      address: '42 Recycle Way, Portland',
      category: 'E-Waste',
      password: 'password123',
    );

    expect(submitResult.isSuccess, isTrue);
    final created = submitResult.fold(
      onSuccess: (value) => value,
      onFailure: (_) => null,
    )!;
    expect(created.status, CompanyApprovalStatus.pending);
    expect(created.email, 'team@greenloop.io');
    expect(service.pendingRequests.length, 1);

    // Duplicate pending registration is blocked.
    final duplicateResult = service.submitRegistration(
      companyName: 'GreenLoop Industries',
      email: 'team@greenloop.io',
      phone: '+1 555-010-2020',
      registrationNumber: 'ECO-2026-99',
      address: '42 Recycle Way, Portland',
      category: 'E-Waste',
      password: 'password123',
    );
    expect(duplicateResult.isFailure, isTrue);

    // Pending company cannot access workspace on login.
    final pendingLogin = service.login(
      identifier: 'team@greenloop.io',
      password: 'password123',
    );
    expect(pendingLogin.isFailure, isTrue);
    expect(service.isCompanyAuthorized, isFalse);

    // Admin approves company.
    final approveResult = service.approveCompany(created.id);
    expect(approveResult.isSuccess, isTrue);
    expect(service.pendingRequests, isEmpty);

    // Approved company can log in with email or phone anytime, even after logout.
    final firstLogin = service.login(
      identifier: 'team@greenloop.io',
      password: 'password123',
    );
    expect(firstLogin.isSuccess, isTrue);
    expect(service.isCompanyAuthorized, isTrue);

    service.logout();
    expect(service.isCompanyAuthorized, isFalse);

    final secondLoginByPhone = service.login(
      identifier: '+15550102020',
      password: 'password123',
    );
    expect(secondLoginByPhone.isSuccess, isTrue);
    expect(service.isCompanyAuthorized, isTrue);
  });

  test('declined company cannot log in and can re-submit registration', () {
    final submitResult = service.submitRegistration(
      companyName: 'Nova Scrap Co',
      email: 'ops@novascrap.com',
      phone: '9876543210',
      registrationNumber: 'REG-77',
      address: '10 Industrial Park',
      category: 'Metal & Glass',
      password: 'secret123',
    );
    final created = submitResult.fold(
      onSuccess: (value) => value,
      onFailure: (_) => null,
    )!;

    service.rejectCompany(created.id, reason: 'Invalid license ID');

    final loginResult = service.login(
      identifier: 'ops@novascrap.com',
      password: 'secret123',
    );
    expect(loginResult.isFailure, isTrue);

    final reapplyResult = service.submitRegistration(
      companyName: 'Nova Scrap Co',
      email: 'ops@novascrap.com',
      phone: '9876543210',
      registrationNumber: 'REG-77-VALID',
      address: '10 Industrial Park',
      category: 'Metal & Glass',
      password: 'secret123',
    );
    expect(reapplyResult.isSuccess, isTrue);
    expect(service.registrations.length, 1);
    expect(service.registrations.first.status, CompanyApprovalStatus.pending);
  });
}
