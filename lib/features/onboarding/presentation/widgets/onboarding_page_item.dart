import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pet_care/core/utils/responsive.dart';

import '../../data/model/onboarding_model.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingModel item;

  const OnboardingPageItem({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: responsiveWidth(context, 20)),
      child: Column(
        children: [
          Container(
            height: responsiveHeight(context, 400),
            width: double.infinity,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.45),
              borderRadius: BorderRadius.circular(36),
            ),
            child: Center(
              child: Image.asset(
                item.image,
                height: responsiveHeight(context, 320),
                width: responsiveWidth(context, 320),
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: responsiveHeight(context, 24)),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontSize: 32.sp,
              fontWeight: FontWeight.w900,
              height: 1.15,
            ),
          ),
          SizedBox(height: responsiveHeight(context, 8)),

          Text(
            item.description,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.textTheme.bodyMedium?.color,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}