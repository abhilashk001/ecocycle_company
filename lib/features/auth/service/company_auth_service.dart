import 'package:ecocycle_company/core/error/failures.dart';
import 'package:ecocycle_company/core/utils/result.dart';
import 'package:ecocycle_company/features/auth/model/company_registration.dart';
import 'package:get/get.dart';

/// Coordinates company registration requests, admin approvals, and login sessions.
class CompanyAuthService extends GetxService {
  final RxList<CompanyRegistration> registrations = <CompanyRegistration>[].obs;
  final Rxn<CompanyRegistration> currentCompany = Rxn<CompanyRegistration>();

  int _idCounter = 0;

  /// Whether an approved company is currently signed in.
  bool get isCompanyAuthorized =>
      currentCompany.value?.status == CompanyApprovalStatus.approved;

  /// All registration requests currently awaiting admin decision.
  List<CompanyRegistration> get pendingRequests => registrations
      .where((item) => item.status == CompanyApprovalStatus.pending)
      .toList();

  /// Submits detailed company registration data and queues an admin request.
  Result<CompanyRegistration> submitRegistration({
    required String companyName,
    required String email,
    required String phone,
    required String registrationNumber,
    required String address,
    required String category,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    final normalizedPhone = _normalizePhone(phone);

    final existingIndex = registrations.indexWhere(
      (item) =>
          item.email.toLowerCase() == normalizedEmail ||
          _normalizePhone(item.phone) == normalizedPhone,
    );

    if (existingIndex != -1) {
      final existing = registrations[existingIndex];
      if (existing.status == CompanyApprovalStatus.approved) {
        return const Err(
          ValidationFailure(
            'This company is already approved. Please sign in.',
          ),
        );
      }
      if (existing.status == CompanyApprovalStatus.pending) {
        return const Err(
          ValidationFailure(
            'A registration request for this email or phone is already pending admin approval.',
          ),
        );
      }
    }

    _idCounter += 1;
    final registration = CompanyRegistration(
      id: 'req_$_idCounter',
      companyName: companyName.trim(),
      email: normalizedEmail,
      phone: phone.trim(),
      registrationNumber: registrationNumber.trim(),
      address: address.trim(),
      category: category.trim(),
      password: password,
      status: CompanyApprovalStatus.pending,
      submittedAt: DateTime.now(),
    );

    if (existingIndex != -1) {
      registrations[existingIndex] = registration;
    } else {
      registrations.insert(0, registration);
    }

    return Success(registration);
  }

  /// Authenticates a company by email or phone; requires admin approval first.
  Result<CompanyRegistration> login({
    required String identifier,
    required String password,
  }) {
    final match = findByIdentifier(identifier);
    if (match == null || match.password != password) {
      return const Err(
        ValidationFailure('Invalid email/phone or password.'),
      );
    }

    return switch (match.status) {
      CompanyApprovalStatus.pending => const Err(
        ValidationFailure(
          'Your registration request is pending admin approval.',
        ),
      ),
      CompanyApprovalStatus.rejected => Err(
        ValidationFailure(
          match.rejectionReason?.isNotEmpty == true
              ? 'Registration declined: ${match.rejectionReason}'
              : 'Your registration request was declined by admin.',
        ),
      ),
      CompanyApprovalStatus.approved => _grantAccess(match),
    };
  }

  /// Grants an approved company session by registration ID (used after approval).
  Result<CompanyRegistration> accessWithApprovedAccount(String registrationId) {
    final match = findById(registrationId);
    if (match == null) {
      return const Err(ValidationFailure('Company registration not found.'));
    }
    if (match.status != CompanyApprovalStatus.approved) {
      return const Err(
        ValidationFailure('Admin approval is required before access.'),
      );
    }
    return _grantAccess(match);
  }

  /// Approves a pending company registration request so the company can access anytime.
  Result<CompanyRegistration> approveCompany(String registrationId) {
    final index = registrations.indexWhere((item) => item.id == registrationId);
    if (index == -1) {
      return const Err(ValidationFailure('Registration request not found.'));
    }

    final updated = registrations[index].copyWith(
      status: CompanyApprovalStatus.approved,
      reviewedAt: DateTime.now(),
      rejectionReason: '',
    );
    registrations[index] = updated;
    if (currentCompany.value?.id == updated.id) {
      currentCompany.value = updated;
    }
    return Success(updated);
  }

  /// Declines a pending company registration request with an optional reason.
  Result<CompanyRegistration> rejectCompany(
    String registrationId, {
    String? reason,
  }) {
    final index = registrations.indexWhere((item) => item.id == registrationId);
    if (index == -1) {
      return const Err(ValidationFailure('Registration request not found.'));
    }

    final updated = registrations[index].copyWith(
      status: CompanyApprovalStatus.rejected,
      reviewedAt: DateTime.now(),
      rejectionReason: reason?.trim(),
    );
    registrations[index] = updated;
    if (currentCompany.value?.id == updated.id) {
      currentCompany.value = null;
    }
    return Success(updated);
  }

  /// Looks up a registration record by email or phone number.
  CompanyRegistration? findByIdentifier(String identifier) {
    final trimmed = identifier.trim();
    final normalizedEmail = trimmed.toLowerCase();
    final normalizedPhone = _normalizePhone(trimmed);

    for (final item in registrations) {
      if (item.email.toLowerCase() == normalizedEmail) {
        return item;
      }
      if (normalizedPhone.isNotEmpty &&
          _normalizePhone(item.phone) == normalizedPhone) {
        return item;
      }
    }
    return null;
  }

  /// Looks up a registration record by its unique ID.
  CompanyRegistration? findById(String registrationId) {
    for (final item in registrations) {
      if (item.id == registrationId) {
        return item;
      }
    }
    return null;
  }

  /// Signs out the current company session without revoking its approval.
  void logout() {
    currentCompany.value = null;
  }

  Result<CompanyRegistration> _grantAccess(CompanyRegistration company) {
    currentCompany.value = company;
    return Success(company);
  }

  String _normalizePhone(String value) {
    return value.replaceAll(RegExp(r'[^\d+]'), '');
  }
}
