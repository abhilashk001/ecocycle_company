import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:ecocycle_company/features/admin_approval/controller/admin_approval_controller.dart';
import 'package:ecocycle_company/features/auth/model/company_registration.dart';
import 'package:ecocycle_company/features/auth/widgets/auth_scaffold.dart';
import 'package:ecocycle_company/features/login/widgets/gradient_login_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Admin review screen for approving or rejecting company registration requests.
class AdminApprovalView extends GetView<AdminApprovalController> {
  const AdminApprovalView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            Row(
              children: [
                InkWell(
                  onTap: () => Get.back<void>(),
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
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Admin Approval Requests',
                    style: TextStyle(
                      color: AppColors.authTextPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Approve submitted company details to grant permanent login access.',
              style: TextStyle(
                color: AppColors.authTextSecondary,
                fontSize: 13.5,
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: Obx(() {
                final items = controller.requests;
                if (items.isEmpty) {
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.authSurface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.authBorder),
                      ),
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.inbox_outlined,
                            color: AppColors.authTextMuted,
                            size: 40,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'No company requests yet',
                            style: TextStyle(
                              color: AppColors.authTextPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Companies that submit the register form will appear here for admin approval.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.authTextSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.only(bottom: 24),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 14),
                  itemBuilder: (_, index) {
                    final request = items[index];
                    return _CompanyRequestCard(
                      request: request,
                      onApprove: () => controller.approveRequest(request.id),
                      onReject: () => controller.rejectRequest(request.id),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompanyRequestCard extends StatelessWidget {
  const _CompanyRequestCard({
    required this.request,
    required this.onApprove,
    required this.onReject,
  });

  final CompanyRegistration request;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final (badgeLabel, badgeColor) = switch (request.status) {
      CompanyApprovalStatus.pending => ('Pending', const Color(0xFFFFB74D)),
      CompanyApprovalStatus.approved => ('Approved', const Color(0xFF66BB6A)),
      CompanyApprovalStatus.rejected => ('Declined', const Color(0xFFFF6B6B)),
    };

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
          Row(
            children: [
              Expanded(
                child: Text(
                  request.companyName,
                  style: const TextStyle(
                    color: AppColors.authTextPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  badgeLabel,
                  style: TextStyle(
                    color: badgeColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _InfoLine(label: 'Email', value: request.email),
          _InfoLine(label: 'Phone', value: request.phone),
          _InfoLine(label: 'License', value: request.registrationNumber),
          _InfoLine(label: 'Category', value: request.category),
          _InfoLine(label: 'Address', value: request.address),
          if (request.status == CompanyApprovalStatus.pending) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onReject,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 48),
                      side: const BorderSide(color: Color(0x66FF6B6B)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Decline',
                      style: TextStyle(color: Color(0xFFFF6B6B)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GradientLoginButton(
                    label: 'Approve',
                    onPressed: onApprove,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 13),
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(color: AppColors.authTextMuted),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(color: AppColors.authTextSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
