import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/constant/color_const.dart';
import '../../../../../core/utils/responsive.dart';

class OtpInputField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool enabled;
  final void Function(String value) onChanged;

  const OtpInputField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: responsiveWidth(context, 58),
      height: responsiveHeight(context, 58),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        enabled: enabled,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        onChanged: onChanged,
        style: theme.textTheme.headlineSmall?.copyWith(
          color: ColorConst.neutral700,
          fontSize: responsiveWidth(context, 26),
          fontWeight: FontWeight.w800,
        ),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: theme.colorScheme.surface,
          contentPadding: EdgeInsets.zero,
          hintText: '•',
          hintStyle: theme.textTheme.headlineSmall?.copyWith(
            color: ColorConst.neutral500,
            fontSize: responsiveWidth(context, 32),
            fontWeight: FontWeight.w900,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              responsiveWidth(context, 16),
            ),
            borderSide: const BorderSide(
              color: ColorConst.neutral300,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              responsiveWidth(context, 16),
            ),
            borderSide: const BorderSide(
              color: ColorConst.neutral300,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              responsiveWidth(context, 16),
            ),
            borderSide: BorderSide(
              color: theme.colorScheme.primary,
              width: 1.6,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
              responsiveWidth(context, 16),
            ),
            borderSide: const BorderSide(
              color: ColorConst.neutral200,
            ),
          ),
        ),
      ),
    );
  }
}