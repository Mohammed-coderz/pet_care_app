import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constant/color_const.dart';
import '../../../../../core/presentation/button/custom_button.dart';
import '../../../../../core/utils/app_message.dart';
import '../../../../../core/utils/responsive.dart';
import '../cubit/email_verification_cubit.dart';
import '../state/email_verification_state.dart';
import '../widget/email_verification_header.dart';
import '../widget/email_verification_image.dart';
import '../widget/otp_input_field.dart';

class EmailVerificationScreen extends StatefulWidget {
  final String email;

  const EmailVerificationScreen({
    super.key,
    required this.email,
  });

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final List<TextEditingController> _otpControllers = List.generate(
    4,
        (_) => TextEditingController(),
  );

  final List<FocusNode> _focusNodes = List.generate(
    4,
        (_) => FocusNode(),
  );

  Timer? _timer;
  int _remainingSeconds = 0;

  bool get _canResend => _remainingSeconds == 0;

  String get _otpCode {
    return _otpControllers.map((controller) => controller.text.trim()).join();
  }

  bool get _isOtpComplete => _otpCode.length == 4;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<EmailVerificationCubit>().requestEmailVerification();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();

    for (final controller in _otpControllers) {
      controller.dispose();
    }

    for (final node in _focusNodes) {
      node.dispose();
    }

    super.dispose();
  }

  void _startTimer(int seconds) {
    _timer?.cancel();

    if (!mounted) return;

    setState(() {
      _remainingSeconds = seconds;
    });

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        if (_remainingSeconds <= 1) {
          timer.cancel();

          setState(() {
            _remainingSeconds = 0;
          });

          return;
        }

        setState(() {
          _remainingSeconds--;
        });
      },
    );
  }

  String _formatTimer() {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;

    final minutesText = minutes.toString().padLeft(2, '0');
    final secondsText = seconds.toString().padLeft(2, '0');

    return '$minutesText:$secondsText';
  }

  void _clearOtp() {
    for (final controller in _otpControllers) {
      controller.clear();
    }

    _focusNodes.first.requestFocus();

    setState(() {});
  }

  void _verifyOtp() {
    if (!_isOtpComplete) {
      AppMessage.showErrorDialog(
        context,
        message: 'Please enter the 4-digit verification code',
      );
      return;
    }

    context.read<EmailVerificationCubit>().verifyEmailCode(
      verificationCode: _otpCode,
    );
  }

  void _resendCode() {
    if (!_canResend) return;

    _clearOtp();

    context.read<EmailVerificationCubit>().requestEmailVerification();
  }

  void _onOtpChanged({
    required String value,
    required int index,
  }) {
    if (value.isNotEmpty && index < 3) {
      _focusNodes[index + 1].requestFocus();
    }

    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    setState(() {});
  }

  void _goNextAfterVerification() {
    debugPrint('Email verified. Go to Home/Profile.');

    // Later:
    // Navigator.pushReplacement(
    //   context,
    //   MaterialPageRoute(
    //     builder: (_) => const ProfileScreen(),
    //   ),
    // );
  }

  Color _secondaryTextColor(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return isDark ? ColorConst.darkTextSecondary : ColorConst.neutral700;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocConsumer<EmailVerificationCubit, EmailVerificationState>(
      listener: (context, state) {
        if (state is EmailVerificationRequestSuccess) {
          _startTimer(
            state.requestEmailVerification.expiresInSeconds,
          );
        }

        if (state is EmailVerificationRequestFailure) {
          AppMessage.showErrorDialog(
            context,
            message: state.message,
          );
        }

        if (state is EmailVerificationVerifySuccess) {
          AppMessage.showSuccessDialog(
            context,
            title: 'Verified',
            message: state.message,
            buttonText: 'Continue',
            onPressed: _goNextAfterVerification,
          );
        }

        if (state is EmailVerificationVerifyFailure) {
          AppMessage.showErrorDialog(
            context,
            message: state.message,
          );
        }
      },
      builder: (context, state) {
        final bool isRequestLoading =
        state is EmailVerificationRequestLoading;

        final bool isVerifyLoading = state is EmailVerificationVerifyLoading;

        final bool isLoading = isRequestLoading || isVerifyLoading;

        return Scaffold(
          // backgroundColor: theme.scaffoldBackgroundColor,
          body: SafeArea(
            child: Column(
              children: [
                EmailVerificationHeader(
                  title: 'Verify Email',
                  onBack: () => Navigator.pop(context),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: responsiveWidth(context, 24),
                    ),
                    child: AbsorbPointer(
                      absorbing: isLoading,
                      child: Column(
                        children: [
                          SizedBox(
                            height: responsiveHeight(context, 34),
                          ),

                          const EmailVerificationImage(),

                          SizedBox(
                            height: responsiveHeight(context, 42),
                          ),

                          Text(
                            'Check your email',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontSize: responsiveWidth(context, 32),
                              fontWeight: FontWeight.w900,
                              height: 1.1,
                            ),
                          ),

                          SizedBox(
                            height: responsiveHeight(context, 14),
                          ),

                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: _secondaryTextColor(context),
                                fontSize: responsiveWidth(context, 18),
                                fontWeight: FontWeight.w400,
                                height: 1.45,
                              ),
                              children: [
                                const TextSpan(
                                  text: 'We sent a verification code to\n',
                                ),
                                TextSpan(
                                  text: widget.email,
                                  style: TextStyle(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(
                            height: responsiveHeight(context, 44),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(
                              4,
                                  (index) {
                                return OtpInputField(
                                  controller: _otpControllers[index],
                                  focusNode: _focusNodes[index],
                                  enabled: !isLoading,
                                  onChanged: (value) {
                                    _onOtpChanged(
                                      value: value,
                                      index: index,
                                    );
                                  },
                                );
                              },
                            ),
                          ),

                          SizedBox(
                            height: responsiveHeight(context, 42),
                          ),

                          AbsorbPointer(
                            absorbing: isRequestLoading,
                            child: CustomButton(
                              text: 'Verify',
                              isLoading: isVerifyLoading,
                              onPressed: isVerifyLoading ? (){} : _verifyOtp,
                            ),
                          ),

                          SizedBox(
                            height: responsiveHeight(context, 30),
                          ),

                          if (_remainingSeconds > 0)
                            Text(
                              'Code expires in ${_formatTimer()}',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: ColorConst.neutral600,
                                fontSize: responsiveWidth(context, 15),
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                          SizedBox(
                            height: responsiveHeight(context, 20),
                          ),

                          _ResendCodeSection(
                            canResend: _canResend,
                            isRequestLoading: isRequestLoading,
                            isLoading: isLoading,
                            remainingTime: _formatTimer(),
                            onResend: _resendCode,
                          ),

                          SizedBox(
                            height: responsiveHeight(context, 70),
                          ),

                          Text(
                            'PET CARE SECURITY',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: ColorConst.neutral400,
                              fontSize: responsiveWidth(context, 13),
                              fontWeight: FontWeight.w700,
                              letterSpacing: 4,
                            ),
                          ),

                          SizedBox(
                            height: responsiveHeight(context, 20),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ResendCodeSection extends StatelessWidget {
  final bool canResend;
  final bool isRequestLoading;
  final bool isLoading;
  final String remainingTime;
  final VoidCallback onResend;

  const _ResendCodeSection({
    required this.canResend,
    required this.isRequestLoading,
    required this.isLoading,
    required this.remainingTime,
    required this.onResend,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Didn't receive a code? ",
          style: theme.textTheme.titleMedium?.copyWith(
            color: isDark ? ColorConst.darkTextSecondary : ColorConst.neutral700,
            fontSize: responsiveWidth(context, 17),
            fontWeight: FontWeight.w400,
          ),
        ),
        GestureDetector(
          onTap: canResend && !isLoading ? onResend : null,
          child: Text(
            isRequestLoading
                ? 'Sending...'
                : canResend
                ? 'Resend'
                : 'Resend in $remainingTime',
            style: theme.textTheme.titleMedium?.copyWith(
              color: canResend && !isLoading
                  ? theme.colorScheme.primary
                  : ColorConst.neutral400,
              fontSize: responsiveWidth(context, 17),
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}