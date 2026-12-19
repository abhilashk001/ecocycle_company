import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:ecocycle_company/features/auth/widgets/auth_scaffold.dart';
import 'package:ecocycle_company/features/login/widgets/auth_text_field.dart';
import 'package:ecocycle_company/features/login/widgets/cosmic_planet_illustration.dart';
import 'package:ecocycle_company/features/login/widgets/gradient_login_button.dart';
import 'package:ecocycle_company/features/register/controller/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Detailed company registration form screen that submits requests to admin.
class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _registrationNumberController =
      TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  RegisterController get _controller => Get.isRegistered<RegisterController>()
      ? Get.find<RegisterController>()
      : Get.put<RegisterController>(RegisterController());

  @override
  void dispose() {
    _companyNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _registrationNumberController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    _controller.submitRegistration(
      companyName: _companyNameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      registrationNumber: _registrationNumberController.text,
      address: _addressController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

    return AuthScaffold(
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: InkWell(
                  onTap: controller.goBack,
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
              const SizedBox(height: 14),
              const _RegisterHeader(),
              const SizedBox(height: 26),
              AuthTextField(
                controller: _companyNameController,
                hintText: 'Company Name',
                prefixIcon: Icons.business_outlined,
                textInputAction: TextInputAction.next,
                validator: controller.validateCompanyName,
              ),
              const SizedBox(height: 14),
              AuthTextField(
                controller: _emailController,
                hintText: 'Business Email',
                prefixIcon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: controller.validateEmail,
              ),
              const SizedBox(height: 14),
              AuthTextField(
                controller: _phoneController,
                hintText: 'Phone Number',
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                validator: controller.validatePhone,
              ),
              const SizedBox(height: 14),
              AuthTextField(
                controller: _registrationNumberController,
                hintText: 'Company Registration / License ID',
                prefixIcon: Icons.badge_outlined,
                textInputAction: TextInputAction.next,
                validator: controller.validateRegistrationNumber,
              ),
              const SizedBox(height: 14),
              AuthTextField(
                controller: _addressController,
                hintText: 'Company Address',
                prefixIcon: Icons.location_on_outlined,
                textInputAction: TextInputAction.next,
                validator: controller.validateAddress,
              ),
              const SizedBox(height: 14),
              Obx(
                () => _CategoryDropdown(
                  value: controller.selectedCategory.value,
                  items: RegisterController.categories,
                  onChanged: controller.setCategory,
                ),
              ),
              const SizedBox(height: 14),
              Obx(
                () => AuthTextField(
                  controller: _passwordController,
                  hintText: 'Password',
                  prefixIcon: Icons.lock_outline_rounded,
                  obscureText: controller.isPasswordObscured.value,
                  textInputAction: TextInputAction.next,
                  validator: controller.validatePassword,
                  suffixIcon: IconButton(
                    onPressed: controller.togglePasswordVisibility,
                    tooltip: controller.isPasswordObscured.value
                        ? 'Show password'
                        : 'Hide password',
                    icon: Icon(
                      controller.isPasswordObscured.value
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.authTextSecondary,
                      size: 21,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Obx(
                () => AuthTextField(
                  controller: _confirmPasswordController,
                  hintText: 'Confirm Password',
                  prefixIcon: Icons.lock_outline_rounded,
                  obscureText: controller.isConfirmPasswordObscured.value,
                  textInputAction: TextInputAction.done,
                  validator: (value) => controller.validateConfirmPassword(
                    value,
                    _passwordController.text,
                  ),
                  onFieldSubmitted: (_) => _handleSubmit(),
                  suffixIcon: IconButton(
                    onPressed: controller.toggleConfirmPasswordVisibility,
                    tooltip: controller.isConfirmPasswordObscured.value
                        ? 'Show confirm password'
                        : 'Hide confirm password',
                    icon: Icon(
                      controller.isConfirmPasswordObscured.value
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.authTextSecondary,
                      size: 21,
                    ),
                  ),
                ),
              ),
              Obx(() {
                final error = controller.errorMessage.value;
                if (error == null || error.isEmpty) {
                  return const SizedBox(height: 22);
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 14, bottom: 14),
                  child: Text(
                    error,
                    style: const TextStyle(
                      color: Color(0xFFFF6B6B),
                      fontSize: 13,
                    ),
                  ),
                );
              }),
              Obx(
                () => GradientLoginButton(
                  label: 'Submit for Approval',
                  isLoading: controller.isSubmitting.value,
                  onPressed: _handleSubmit,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Already have an account? ',
                      style: TextStyle(
                        color: AppColors.authTextMuted,
                        fontSize: 13.5,
                      ),
                    ),
                    InkWell(
                      onTap: controller.goBack,
                      borderRadius: BorderRadius.circular(6),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 4,
                        ),
                        child: Text(
                          'Login',
                          style: TextStyle(
                            color: AppColors.authAccent,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RegisterHeader extends StatelessWidget {
  const _RegisterHeader();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  'Company\nRegister',
                  style: TextStyle(
                    color: AppColors.authTextPrimary,
                    fontSize: 31,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Submit details for admin approval',
                style: TextStyle(
                  color: AppColors.authTextSecondary,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8),
        CosmicPlanetIllustration(size: 112),
      ],
    );
  }
}

class _CategoryDropdown extends StatelessWidget {
  const _CategoryDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  static const _borderRadius = BorderRadius.all(Radius.circular(14));

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      dropdownColor: AppColors.authSurface,
      iconEnabledColor: AppColors.authTextSecondary,
      style: const TextStyle(
        color: AppColors.authTextPrimary,
        fontSize: 15,
        fontWeight: FontWeight.w400,
      ),
      decoration: const InputDecoration(
        filled: true,
        fillColor: AppColors.authSurface,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        prefixIcon: Padding(
          padding: EdgeInsets.only(left: 16, right: 12),
          child: Icon(
            Icons.category_outlined,
            color: AppColors.authIcon,
            size: 21,
          ),
        ),
        prefixIconConstraints: BoxConstraints(minWidth: 48, minHeight: 24),
        border: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: BorderSide(color: AppColors.authBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: BorderSide(color: AppColors.authBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: _borderRadius,
          borderSide: BorderSide(color: AppColors.authAccent, width: 1.4),
        ),
      ),
      items: items
          .map(
            (category) => DropdownMenuItem<String>(
              value: category,
              child: Text(category, overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}
