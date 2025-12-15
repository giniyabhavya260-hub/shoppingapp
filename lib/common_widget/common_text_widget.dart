import 'package:flutter/material.dart';
import 'package:product_test_api/helper/appcolors.dar.dart';
import 'package:product_test_api/helper/style.dart';

class CommonTextWidget extends StatefulWidget {
  const CommonTextWidget(
      {super.key,
        this.txtController,
        this.isPasswordVisible,
        this.keyboardType,
        this.textInputAction,
        this.textCapitalization,
        this.prefixIcon,
        required this.hintText,
        this.onSuffixIconTap,
        this.border,
        this.height,
        this.style,
        this.wrapPrefixIconInContainer = false,
        this.onChanged,
        this.obscureText,
      this.maxLines =1});

  final TextEditingController? txtController;
  final bool? isPasswordVisible;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization? textCapitalization;
  final Widget? prefixIcon;
  final String hintText;
  final VoidCallback? onSuffixIconTap;
  final InputBorder? border;
  final double? height;
  final TextStyle? style;
  final bool wrapPrefixIconInContainer;
  final Function(String)? onChanged;
  final bool? obscureText;
  final int? maxLines;

  @override
  State<CommonTextWidget> createState() => _CommonTextWidgetState();
}

class _CommonTextWidgetState extends State<CommonTextWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height ?? 45,
      child: TextField(
        controller: widget.txtController,
        textAlign: TextAlign.start,
        onChanged: widget.onChanged,
        obscureText: widget.isPasswordVisible ?? false,
        keyboardType: widget.keyboardType ?? TextInputType.text,
        textCapitalization:
        widget.textCapitalization ?? TextCapitalization.words,
        decoration: InputDecoration(
          hint: Text(
            widget.hintText,
            style: widget.style ??
                poppinsW500.copyWith(color: Colors.black54),
          ),
          prefixIcon: widget.prefixIcon == null
              ? null
              : widget.wrapPrefixIconInContainer
              ? Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border:
              Border.all(color: AppColors.colorD4D4D4, width: 1),
            ),
            child: widget.prefixIcon,
          )
              : widget.prefixIcon,
          border: widget.border ??
              OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                BorderSide(color: AppColors.colorD4D4D4, width: 1.0),
              ),
          enabledBorder: widget.border ??
              OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                BorderSide(color: AppColors.colorD4D4D4, width: 1.0),
              ),
          focusedBorder: widget.border ??
              OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                BorderSide(color: AppColors.colorD4D4D4, width: 1.0),
              ),
          suffixIcon: widget.onSuffixIconTap == null
              ? null
              : IconButton(
            icon: Icon(
              !(widget.isPasswordVisible ?? false)
                  ? Icons.visibility
                  : Icons.visibility_off,
            ),
            onPressed: () {
              widget.onSuffixIconTap?.call();
            },
          ),
        ),
        textInputAction: widget.textInputAction ?? TextInputAction.next,
      ),
    );
  }
}
