import 'package:flutter/material.dart';

import '../../../../../core/constant/color_const.dart';

class AuthHeaderImage extends StatelessWidget {
  final String image;

  const AuthHeaderImage({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 188,
      height: 188,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: ColorConst.white,
          width: 6,
        ),
        boxShadow: [
          BoxShadow(
            color: ColorConst.black.withOpacity(0.08),
            blurRadius: 30,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          image,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}