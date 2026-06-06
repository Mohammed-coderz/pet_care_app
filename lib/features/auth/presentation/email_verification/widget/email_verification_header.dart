import 'package:flutter/material.dart';

import '../../../../../core/constant/color_const.dart';
import '../../../../../core/utils/responsive.dart';

class EmailVerificationHeader extends StatelessWidget {
  final String title;
  final VoidCallback onBack;

  const EmailVerificationHeader({
    super.key,
    required this.title,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: responsiveHeight(context, 84),
      padding: EdgeInsets.symmetric(
        horizontal: responsiveWidth(context, 22),
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: ColorConst.black.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: Icon(
              Icons.arrow_back,
              size: responsiveWidth(context, 30),
            ),
          ),

          SizedBox(width: responsiveWidth(context, 12)),

          Expanded(
            child: Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: responsiveWidth(context, 24),
                fontWeight: FontWeight.w900,
              ),
            ),
          ),

          Container(
            width: responsiveWidth(context, 46),
            height: responsiveWidth(context, 46),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorConst.primary100,
              border: Border.all(
                color: ColorConst.primary200,
                width: 2,
              ),
            ),
            child: Icon(
              Icons.person,
              color: theme.colorScheme.primary,
              size: responsiveWidth(context, 26),
            ),
          ),
        ],
      ),
    );
  }
}