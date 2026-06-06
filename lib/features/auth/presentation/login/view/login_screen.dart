import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pet_care/core/presentation/button/custom_button.dart';
import 'package:pet_care/core/utils/responsive.dart';

import '../../../../../core/app_setting/theme/presentation/cubit/theme_cubit.dart';
import '../../../../../core/constant/color_const.dart';
import '../../../../../core/constant/png_const.dart';
import '../../../../../core/utils/app_message.dart';
import '../../../../../core/utils/app_validator.dart';
import '../../email_verification/cubit/email_verification_cubit.dart';
import '../../email_verification/view/email_verification_screen.dart';
import '../../register/view/register_screen.dart';
import '../cubit/login_cubit.dart';
import '../state/login_state.dart';
import '../widget/auth_header_image.dart';
import '../../../../../core/presentation/text_field/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordHidden = true;

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordHidden = !_isPasswordHidden;
    });
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;

    context.read<LoginCubit>().login(
      login: _loginController.text.trim(),
      password: _passwordController.text.trim(),
    );
  }

  void _goToRegister() {
    debugPrint('Go to register screen');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RegisterScreen(),
      ),
    );
  }

  void _forgotPassword() {
    debugPrint('Forgot password');
  }

  void _goNextAfterLogin() {
    debugPrint('Go to profile/home screen');

    // Navigator.pushReplacement(
    //   context,
    //   MaterialPageRoute(
    //     builder: (_) => const ProfileScreen(),
    //   ),
    // );
  }

  String _getAccountStatusMessage(String accountStatus) {
    switch (accountStatus) {
      case 'pending':
        return 'Your account is pending approval. Please wait until it is activated.';
      case 'inactive':
        return 'Your account is inactive. Please contact support.';
      case 'blocked':
        return 'Your account is blocked. Please contact support.';
      default:
        return 'Your account is not active. Please contact support.';
    }
  }

  void _handleLoginNavigation(LoginSuccessState state) {
    final user = state.loginResponse.user;

    final accountStatus = user.accountStatus?.toLowerCase();

    if (accountStatus != null && accountStatus != 'active') {
      AppMessage.showErrorDialog(
        context,
        title: 'Account Not Active',
        message: _getAccountStatusMessage(accountStatus),
      );
      return;
    }

    if (user.isEmailVerified != true) {
      AppMessage.showSuccessDialog(
        context,
        title: 'Welcome',
        message: 'Login successful. Please verify your email to continue.',
        buttonText: 'Verify Email',
        onPressed: () {
          context.read<EmailVerificationCubit>().requestEmailVerification();
          // Later:
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => EmailVerificationScreen(
                email: user.email,
              ),
            ),
          );

          debugPrint('Go to Verify Email Screen: ${user.email}');
        },
      );
      return;
    }

    if (user.isPhoneVerified == false) {
      AppMessage.showSuccessDialog(
        context,
        title: 'Welcome',
        message: 'Login successful. Please verify your phone number to continue.',
        buttonText: 'Verify Phone',
        onPressed: () {
          // Later:
          // Navigator.pushReplacement(
          //   context,
          //   MaterialPageRoute(
          //     builder: (_) => VerifyPhoneScreen(
          //       phone: user.phone,
          //     ),
          //   ),
          // );

          debugPrint('Go to Verify Phone Screen: ${user.phone}');
        },
      );
      return;
    }

    AppMessage.showSuccessDialog(
      context,
      title: 'Welcome',
      message: state.message,
      buttonText: 'Continue',
      onPressed: () {
        // Later:
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(
        //     builder: (_) => const HomeScreen(),
        //   ),
        // );

        debugPrint('Go to Home/Profile Screen');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccessState) {
          // AppMessage.showSuccessDialog(
          //   context,
          //   title: 'Welcome',
          //   message: state.message,
          //   buttonText: 'Continue',
          //   onPressed: _goNextAfterLogin,
          // );
          _handleLoginNavigation(state);
        }

        if (state is LoginErrorState) {
          AppMessage.showErrorDialog(context, message: state.message);
        }
      },
      builder: (context, state) {
        final bool isLoading = state is LoginLoadingState;

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          body: SafeArea(
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        SizedBox(height: responsiveHeight(context, 24)),
                        AuthHeaderImage(image: PngConst.onboarding1),
                        SizedBox(height: responsiveHeight(context, 24)),
                        Text(
                          'Welcome Back',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineLarge?.copyWith(
                            color: theme.colorScheme.primary,
                            fontSize: 36.sp,
                            fontWeight: FontWeight.w900,
                            height: 1.1,
                          ),
                        ),
                        SizedBox(height: responsiveHeight(context, 16)),
                        Text(
                          "Log in to Pet Care to manage your furry\nfriend's care.",
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: ColorConst.neutral700,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w400,
                            height: 1.35,
                          ),
                        ),
                        SizedBox(height: responsiveHeight(context, 24)),
                        CustomTextField(
                          controller: _loginController,
                          title: 'Email Address',
                          hint: 'you@example.com',
                          prefixIcon: Icons.mail_outline,
                          keyboardType: TextInputType.emailAddress,
                          validator: AppValidator.login,
                        ),
                        SizedBox(height: responsiveHeight(context, 16)),
                        CustomTextField(
                          controller: _passwordController,
                          title: 'Password',
                          hint: '••••••••',
                          prefixIcon: Icons.lock_outline,
                          obscureText: _isPasswordHidden,
                          validator: AppValidator.password,
                          suffixIcon: IconButton(
                            onPressed: _togglePasswordVisibility,
                            icon: Icon(
                              _isPasswordHidden
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 30,
                            ),
                          ),
                        ),
                        SizedBox(height: responsiveHeight(context, 16)),
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: TextButton(
                            onPressed: isLoading ? null : _forgotPassword,
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 40),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'Forgot password?',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.primary,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: responsiveHeight(context, 24)),
                        CustomButton(
                          text: 'Login',
                          isLoading: isLoading,
                          onPressed: _login,
                        ),
                        SizedBox(height: responsiveHeight(context, 24)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account? ",
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: ColorConst.neutral700,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            GestureDetector(
                              onTap: isLoading ? null : _goToRegister,
                              child: Text(
                                'Register here',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: ColorConst.secondary,
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: responsiveHeight(context, 24)),
                      ],
                    ),
                  ),
                ),
                Positioned(top: 8, right: 20, child: _ThemeToggleButton()),

              ],
            ),
          ),
        );
      },
    );
  }
}

class _ThemeToggleButton extends StatelessWidget {
  const _ThemeToggleButton();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Theme.of(context).colorScheme.surface,
      shape: const CircleBorder(),
      elevation: 0,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () {
          context.read<ThemeCubit>().toggleTheme();
        },
        child: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Icon(
            isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            color: Theme.of(context).colorScheme.primary,
            size: 24,
          ),
        ),
      ),
    );
  }
}
