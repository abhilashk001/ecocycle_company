import 'package:ecocycle_company/features/auth/model/company_registration.dart';
import 'package:ecocycle_company/features/auth/service/company_auth_service.dart';
import 'package:ecocycle_company/features/auth/utils/auth_feedback.dart';
import 'package:get/get.dart';

/// Controller for reviewing and approving or declining company registrations.
class AdminApprovalController extends GetxController {
  AdminApprovalController({CompanyAuthService? authService})
    : _injectedAuthService = authService;

  final CompanyAuthService? _injectedAuthService;

  CompanyAuthService get authService => _injectedAuthService ??
      (Get.isRegistered<CompanyAuthService>()
          ? Get.find<CompanyAuthService>()
          : Get.put<CompanyAuthService>(
              CompanyAuthService(),
              permanent: true,
            ));

  /// All submitted company registration requests.
  RxList<CompanyRegistration> get requests => authService.registrations;

  /// Approves a company registration so it can sign in and access anytime.
  void approveRequest(String registrationId) {
    final result = authService.approveCompany(registrationId);
    result.fold(
      onSuccess: (company) => AuthFeedback.show(
        '${company.companyName} approved. Company can now access anytime.',
      ),
      onFailure: (failure) => AuthFeedback.show(failure.message, isError: true),
    );
  }

  /// Declines a company registration request.
  void rejectRequest(String registrationId, {String? reason}) {
    final result = authService.rejectCompany(
      registrationId,
      reason: reason ?? 'Details could not be verified.',
    );
    result.fold(
      onSuccess: (company) => AuthFeedback.show(
        '${company.companyName} request declined.',
      ),
      onFailure: (failure) => AuthFeedback.show(failure.message, isError: true),
    );
  }
}
