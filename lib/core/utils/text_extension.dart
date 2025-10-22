import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

extension TextStyleExtensions on String {
  /// Regular white text (default size)
  Text asText({
    double? fontSize = 16,
    FontWeight? fontWeight = FontWeight.normal,
    TextAlign? textAlign = TextAlign.center,
    double? letterSpacing,
    Color? color = AppColors.textWhite,
  }) {
    return Text(
      this,
      textAlign: textAlign,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
      ),
    );
  }
}
