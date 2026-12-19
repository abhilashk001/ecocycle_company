import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:ecocycle_company/core/routes/app_routes.dart';
import 'package:ecocycle_company/features/auth/model/company_registration.dart';
import 'package:ecocycle_company/features/auth/service/company_auth_service.dart';
import 'package:ecocycle_company/features/auth/utils/auth_feedback.dart';
import 'package:ecocycle_company/features/auth/widgets/auth_scaffold.dart';
import 'package:ecocycle_company/features/login/widgets/gradient_login_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Displays live admin-approval progress for a submitted company registration.
class RegistrationStatusView extends StatelessWidget {
  const RegistrationStatusView({super.key});

  CompanyAuthService get _authService => Get.isRegistered<CompanyAuthService>()
      ? Get.find<CompanyAuthService>()
      : Get.put<CompanyAuthService>(CompanyAuthService(), permanent: true);

  void _backToLogin(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Get.until(
        (route) => route.settings.name == AppRoutes.login || route.isFirst,
      );
    } else {
      Get.offAllNamed<void>(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final registrationId = Get.arguments as String?;

    return AuthScaffold(
      child: Obx(() {
        final registration = registrationId != null
            ? _authService.findById(registrationId)
            : (_authService.registrations.isNotEmpty
                  ? _authService.registrations.first
                  : null);

        if (registration == null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'No registration request found.',
                    style: TextStyle(
                      color: AppColors.authTextPrimary,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GradientLoginButton(
                    label: 'Back to Login',
                    onPressed: () => _backToLogin(context),
                  ),
                ],
              ),
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: InkWell(
                  onTap: () => _backToLogin(context),
                  borderRadius: BorderRadius.circular(12),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 2, vertical: 8),
                    child: Icon(
                      Icons.arrow_back,
                      color: AppColors.authTextPrimary,
                      size: 22,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _StatusHeaderCard(registration: registration),
              const SizedBox(height: 20),
              _SubmittedDetailsCard(registration: registration),
              const SizedBox(height: 24),
              if (registration.status == CompanyApprovalStatus.approved)
                GradientLoginButton(
                  label: 'Enter Company Dashboard',
                  onPressed: () {
                    final result = _authService.accessWithApprovedAccount(
                      registration.id,
                    );
                    result.fold(
                      onSuccess: (_) => Get.offAllNamed<void>(AppRoutes.home),
                      onFailure: (f) => AuthFeedback.show(f.message, isError: true),
                    );
                  },
                )
              else if (registration.status == CompanyApprovalStatus.pending) ...[
                GradientLoginButton(
                  label: 'Review in Admin Portal',
                  onPressed: () => Get.toNamed<void>(AppRoutes.adminApprovals),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => _backToLogin(context),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 52),
                    side: const BorderSide(color: AppColors.authBorder),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Back to Login',
                    style: TextStyle(color: AppColors.authTextPrimary),
                  ),
                ),
              ] else ...[
                GradientLoginButton(
                  label: 'Register Again',
                  onPressed: () => Get.offNamed<void>(AppRoutes.register),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => _backToLogin(context),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 52),
                    side: const BorderSide(color: AppColors.authBorder),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Back to Login',
                    style: TextStyle(color: AppColors.authTextPrimary),
                  ),
                ),
              ],
            ],
          ),
        );
      }),
    );
  }
}

class _StatusHeaderCard extends StatelessWidget {
  const _StatusHeaderCard({required this.registration});

  final CompanyRegistration registration;

  @override
  Widget build(BuildContext context) {
    final (icon, accentColor, title, subtitle) = switch (registration.status) {
      CompanyApprovalStatus.pending => (
        Icons.hourglass_top_rounded,
        const Color(0xFFFFB74D),
        'Request Sent to Admin',
        'Your company details have been submitted for review. Once approved by an admin, you can sign in and access your account anytime.',
      ),
      CompanyApprovalStatus.approved => (
        Icons.verified_rounded,
        const Color(0xFF66BB6A),
        'Approved by Admin',
        'Your company account is verified and active. You can sign in and access EcoCycle anytime.',
      ),
      CompanyApprovalStatus.rejected => (
        Icons.cancel_outlined,
        const Color(0xFFFF6B6B),
        'Request Declined',
        registration.rejectionReason?.isNotEmpty == true
            ? 'Reason: ${registration.rejectionReason}'
            : 'Your registration request was declined. Please update your details and re-apply.',
      ),
    };

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.authSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.authBorder),
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: accentColor, size: 30),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.authTextPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.authTextSecondary,
              fontSize: 13.5,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _SubmittedDetailsCard extends StatelessWidget {
  const _SubmittedDetailsCard({required this.registration});

  final CompanyRegistration registration;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.authSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.authBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Submitted Company Details',
            style: TextStyle(
              color: AppColors.authTextPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          _DetailRow(label: 'Company', value: registration.companyName),
          _DetailRow(label: 'Email', value: registration.email),
          _DetailRow(label: 'Phone', value: registration.phone),
          _DetailRow(
            label: 'License ID',
            value: registration.registrationNumber,
          ),
          _DetailRow(label: 'Category', value: registration.category),
          _DetailRow(label: 'Address', value: registration.address),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 88,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.authTextMuted,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.authTextPrimary,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
