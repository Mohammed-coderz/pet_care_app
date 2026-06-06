import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constant/color_const.dart';
import '../../../../../core/presentation/button/custom_button.dart';
import '../../../../../core/presentation/date_picker/custom_date_picker_field.dart';
import '../../../../../core/presentation/dropdown/custom_dropdown_field.dart';
import '../../../../../core/presentation/text_field/custom_text_field.dart';
import '../../../../../core/utils/app_message.dart';
import '../../../../../core/utils/app_validator.dart';
import '../cubit/register_cubit.dart';
import '../state/register_state.dart';
import '../widget/register_header.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
  });

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _birthDateController = TextEditingController();

  String? _selectedGender;
  bool _isPasswordHidden = true;

  final List<String> _genders = const [
    'male',
    'female',
    'other',
  ];

  @override
  void dispose() {
    _fullNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordHidden = !_isPasswordHidden;
    });
  }

  Map<String, dynamic> _buildRegisterData() {
    final Map<String, dynamic> data = {
      'full_name': _fullNameController.text.trim(),
      'username': _usernameController.text.trim(),
      'email': _emailController.text.trim(),
      'phone': _phoneController.text.trim(),
      'password': _passwordController.text.trim(),
    };

    if (_selectedGender != null && _selectedGender!.isNotEmpty) {
      data['gender'] = _selectedGender;
    }

    if (_birthDateController.text.trim().isNotEmpty) {
      data['birth_date'] = _birthDateController.text.trim();
    }

    return data;
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    final data = _buildRegisterData();

    context.read<RegisterCubit>().register(
      data: data,
    );
  }

  void _goToLogin() {
    Navigator.pop(context);
  }

  String _genderTitle(String gender) {
    switch (gender) {
      case 'male':
        return 'Male';
      case 'female':
        return 'Female';
      default:
        return 'Other';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccessState) {
          AppMessage.showSuccessDialog(
            context,
            title: 'Account Created',
            message: state.message,
            buttonText: 'Login',
            onPressed: _goToLogin,
          );
        }

        if (state is RegisterErrorState) {
          AppMessage.showErrorDialog(
            context,
            message: state.message,
          );
        }
      },
      builder: (context, state) {
        final bool isLoading = state is RegisterLoadingState;

        return Scaffold(
          backgroundColor: Theme.of(context).brightness == Brightness.dark
              ? theme.scaffoldBackgroundColor
              : ColorConst.neutral50,
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 8.h,
                ),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(34.r),
                    boxShadow: [
                      BoxShadow(
                        color: ColorConst.black.withOpacity(0.08),
                        blurRadius: 30,
                        offset: const Offset(0, 18),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const RegisterHeader(),

                      SizedBox(height: 68.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 28.w),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              Text(
                                'Create Account',
                                textAlign: TextAlign.center,
                                style:
                                theme.textTheme.headlineMedium?.copyWith(
                                  fontSize: 36.sp,
                                  fontWeight: FontWeight.w900,
                                  height: 1.1,
                                ),
                              ),

                              SizedBox(height: 14.h),

                              Text(
                                'Join Pet Care and manage your furry friends\nwith ease.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: Theme.of(context).brightness ==
                                      Brightness.dark
                                      ? ColorConst.darkTextSecondary
                                      : ColorConst.neutral700,
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.w400,
                                  height: 1.35,
                                ),
                              ),

                              SizedBox(height: 38.h),

                              CustomTextField(
                                controller: _fullNameController,
                                title: 'Full Name',
                                hint: 'Jane Doe',
                                prefixIcon: Icons.person_outline,
                                validator: AppValidator.fullName,
                              ),

                              SizedBox(height: 22.h),

                              CustomTextField(
                                controller: _usernameController,
                                title: 'Username',
                                hint: 'janedoe99',
                                prefixIcon: Icons.alternate_email,
                                validator: AppValidator.username,
                              ),

                              SizedBox(height: 22.h),

                              CustomTextField(
                                controller: _emailController,
                                title: 'Email Address',
                                hint: 'jane@example.com',
                                prefixIcon: Icons.mail_outline,
                                keyboardType: TextInputType.emailAddress,
                                validator: AppValidator.email,
                              ),

                              SizedBox(height: 22.h),

                              CustomTextField(
                                controller: _phoneController,
                                title: 'Phone Number',
                                hint: '0790000000',
                                prefixIcon: Icons.phone_android_outlined,
                                keyboardType: TextInputType.phone,
                                validator: AppValidator.phone,
                              ),

                              SizedBox(height: 22.h),

                              CustomTextField(
                                controller: _passwordController,
                                title: 'Password',
                                hint: '••••••••',
                                prefixIcon: Icons.lock_outline,
                                obscureText: _isPasswordHidden,
                                validator: AppValidator.password,
                                suffixIcon: IconButton(
                                  onPressed: isLoading
                                      ? null
                                      : _togglePasswordVisibility,
                                  icon: Icon(
                                    _isPasswordHidden
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                  ),
                                ),
                              ),

                              SizedBox(height: 22.h),

                              CustomDropdownField<String>(
                                title: 'Gender',
                                hint: 'Select...',
                                value: _selectedGender,
                                items: _genders.map((gender) {
                                  return DropdownMenuItem<String>(
                                    value: gender,
                                    child: Text(
                                      _genderTitle(gender),
                                    ),
                                  );
                                }).toList(),
                                onChanged: isLoading
                                    ? null
                                    : (value) {
                                  setState(() {
                                    _selectedGender = value;
                                  });
                                },
                                validator: (value) {
                                  // Gender is optional.
                                  return null;
                                },
                              ),

                              SizedBox(height: 22.h),

                              CustomDatePickerField(
                                controller: _birthDateController,
                                title: 'Birth Date',
                                hint: 'yyyy-mm-dd',
                                validator: (value) {
                                  // Birth date is optional.
                                  return null;
                                },
                              ),

                              SizedBox(height: 42.h),

                              CustomButton(
                                text: 'Register',
                                isLoading: isLoading,
                                onPressed: _register,
                              ),

                              SizedBox(height: 28.h),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Already have an account? ',
                                    style:
                                    theme.textTheme.titleMedium?.copyWith(
                                      color: Theme.of(context).brightness ==
                                          Brightness.dark
                                          ? ColorConst.darkTextSecondary
                                          : ColorConst.neutral700,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: isLoading ? null : _goToLogin,
                                    child: Text(
                                      'Login',
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                        color: theme.colorScheme.primary,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 34.h),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}