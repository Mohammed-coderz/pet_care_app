import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constant/color_const.dart';

class CustomDatePickerField extends StatelessWidget {
  final TextEditingController controller;
  final String title;
  final String hint;
  final String? Function(String?)? validator;
  final void Function(DateTime selectedDate)? onDateSelected;

  const CustomDatePickerField({
    super.key,
    required this.controller,
    required this.title,
    required this.hint,
    this.validator,
    this.onDateSelected,
  });

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 18, now.month, now.day),
      firstDate: DateTime(1950),
      lastDate: now,
      builder: (context, child) {
        final theme = Theme.of(context);

        return Theme(
          data: theme.copyWith(
            colorScheme: theme.colorScheme.copyWith(
              primary: ColorConst.primary,
              secondary: ColorConst.secondary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (selectedDate == null) return;

    final formattedDate = _formatDateForApi(selectedDate);

    controller.text = formattedDate;

    if (onDateSelected != null) {
      onDateSelected!(selectedDate);
    }
  }

  String _formatDateForApi(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: controller,
          readOnly: true,
          validator: validator,
          onTap: () => _pickDate(context),
          style: theme.textTheme.titleMedium?.copyWith(
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: const Icon(
              Icons.calendar_month_outlined,
              size: 28,
            ),
            filled: true,
            fillColor: theme.colorScheme.surface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 22,
            ),
            hintStyle: theme.textTheme.titleMedium?.copyWith(
              color: ColorConst.neutral400,
              fontSize: 19.sp,
              fontWeight: FontWeight.w400,
            ),
            prefixIconColor: ColorConst.neutral500,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: const BorderSide(
                color: ColorConst.neutral200,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: const BorderSide(
                color: ColorConst.neutral200,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: const BorderSide(
                color: ColorConst.primary,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: const BorderSide(
                color: ColorConst.error,
                width: 1.2,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22),
              borderSide: const BorderSide(
                color: ColorConst.error,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}