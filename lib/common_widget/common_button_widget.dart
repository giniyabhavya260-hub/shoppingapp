import 'package:flutter/material.dart';
import 'package:product_test_api/helper/appcolors.dar.dart';
import 'package:product_test_api/helper/style.dart';

class CommonButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String? btnText;
  final double? fontSize;
  final Color? backgroundColor;
  final double? radius;
  final BorderSide? borderSide;
  final Color? txtColor;
  final double? width;
  final Widget? icon;
  final IconAlignment? iconAlignment;
  final TextAlign? textAlign;
  final TextStyle? style;

  const CommonButton({
    super.key,
    required this.onPressed,
    required this.btnText,
    this.fontSize,
    this.backgroundColor,
    this.radius,
    this.borderSide,
    this.txtColor,
    this.width,
    this.icon,
    this.iconAlignment,
    this.style,
    this.textAlign,
  });

  get align => false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: width ?? double.infinity,
      child: icon != null
          ? ElevatedButton.icon(
        onPressed: onPressed,
        icon: icon,
        iconAlignment: iconAlignment ?? IconAlignment.start,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.colorF2F3F6,
          padding: const EdgeInsets.symmetric(
            horizontal: 32,
            vertical: 13,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? 6.0),
            side:
            borderSide ??
                BorderSide(color: AppColors.white, width: 0),
          ),
        ),
        label: Text(
          btnText ?? '',
          style: poppinsW500.copyWith(
            fontSize: fontSize ?? 14,
            color: txtColor ?? AppColors.color141718,
          ),
        ),
      )
          : ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.black,
          padding: const EdgeInsets.symmetric(
            horizontal: 32,
            vertical: 13,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? 10.0),
            side:
            borderSide ??
                BorderSide(color: AppColors.black, width: 0),
          ),
        ),
        child: Text(
          btnText ?? '',
          textAlign: textAlign ?? TextAlign.center,
          style:
          style ??
              poppinsW500.copyWith(
                fontSize: fontSize ?? 14,
                color: txtColor ?? AppColors.color141718,
              ),
        ),
      ),
    );
  }
}
