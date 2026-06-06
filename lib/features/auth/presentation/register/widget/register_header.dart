import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constant/color_const.dart';
import '../../../../../core/constant/svg_const.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          height: 170,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: ColorConst.primary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(34),
              topRight: Radius.circular(34),
            ),
          ),
        ),
        Positioned(
          bottom: -44,
          child: Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: ColorConst.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: ColorConst.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Center(
              child: SvgPicture.asset(
                SvgConst.petLogo,
                width: 42,
                height: 42,
                colorFilter: const ColorFilter.mode(
                  ColorConst.primary700,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}