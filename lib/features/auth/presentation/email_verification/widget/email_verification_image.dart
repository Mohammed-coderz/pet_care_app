import 'package:flutter/material.dart';

import '../../../../../core/constant/color_const.dart';
import '../../../../../core/constant/png_const.dart';
import '../../../../../core/utils/responsive.dart';

class EmailVerificationImage extends StatelessWidget {
  const EmailVerificationImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: responsiveWidth(context, 270),
      height: responsiveHeight(context, 210),
      decoration: BoxDecoration(
        color: ColorConst.primary50,
        borderRadius: BorderRadius.circular(
          responsiveWidth(context, 38),
        ),
      ),
      child: Center(
        child: Container(
          width: responsiveWidth(context, 170),
          height: responsiveHeight(context, 130),
          decoration: BoxDecoration(
            color: ColorConst.white.withOpacity(0.65),
            borderRadius: BorderRadius.circular(
              responsiveWidth(context, 8),
            ),
          ),
          child: Image.asset(
            PngConst.emailVerification,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}