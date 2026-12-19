import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:ecocycle_company/core/constants/app_constants.dart';
import 'package:ecocycle_company/features/auth/widgets/auth_scaffold.dart';
import 'package:ecocycle_company/features/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Authenticated workspace screen accessible by admin-approved companies anytime.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Obx(() {
          final company = controller.company;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      AppConstants.appName,
                      style: TextStyle(
                        color: AppColors.authTextPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: controller.logout,
                    tooltip: 'Logout',
                    icon: const Icon(
                      Icons.logout_rounded,
                      color: AppColors.authTextSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.authSurface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.authBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0x2666BB6A),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.verified_rounded,
                                color: Color(0xFF66BB6A),
                                size: 15,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Admin Approved',
                                style: TextStyle(
                                  color: Color(0xFF66BB6A),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      company?.companyName ?? 'Welcome, Company Partner',
                      style: const TextStyle(
                        color: AppColors.authTextPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      company != null
                          ? '${company.category} • License ${company.registrationNumber}'
                          : 'Your company account has full access.',
                      style: const TextStyle(
                        color: AppColors.authTextSecondary,
                        fontSize: 14,
                      ),
                    ),
                    if (company != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        '${company.email} • ${company.phone}',
                        style: const TextStyle(
                          color: AppColors.authTextMuted,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: controller.logout,
                icon: const Icon(
                  Icons.logout_rounded,
                  color: AppColors.authTextPrimary,
                  size: 18,
                ),
                label: const Text(
                  'Sign Out',
                  style: TextStyle(color: AppColors.authTextPrimary),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  side: const BorderSide(color: AppColors.authBorder),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
