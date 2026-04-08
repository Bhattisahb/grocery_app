import 'package:flutter/material.dart';

enum TextFormFieldVariant {
  FillBluegray50,
  FillRedA200,
  FillYellow900,
  FillBlue700,
}

enum TextFormFieldPadding { PaddingAll8, PaddingAll12, PaddingAll19 }

enum TextFormFieldFontStyle { PoppinsRegular16 }

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    Key? key,
    this.width,
    this.focusNode,
    this.controller,
    this.hintText,
    this.margin,
    this.variant,
    this.padding,
    this.fontStyle,
    this.textInputAction,
    this.alignment,
    this.suffix,
    this.suffixConstraints,
    this.prefix,
    this.prefixConstraints,
    this.validator,
    this.isObscureText,
    this.isRequired,
  }) : super(key: key);

  final double? width;
  final FocusNode? focusNode;
  final TextEditingController? controller;
  final String? hintText;
  final EdgeInsetsGeometry? margin;
  final TextFormFieldVariant? variant;
  final TextFormFieldPadding? padding;
  final TextFormFieldFontStyle? fontStyle;
  final TextInputAction? textInputAction;
  final Alignment? alignment;
  final Widget? suffix;
  final BoxConstraints? suffixConstraints;
  final Widget? prefix;
  final BoxConstraints? prefixConstraints;
  final String? Function(String?)? validator;
  final bool? isObscureText;
  final bool? isRequired;

  @override
  Widget build(BuildContext context) {
    Widget field = SizedBox(
      width: width,
      child: TextFormField(
        focusNode: focusNode,
        controller: controller,
        textInputAction: textInputAction,
        validator: validator,
        obscureText: isObscureText ?? false,
        style: _textStyle(),
        decoration: InputDecoration(
          hintText: hintText,
          filled: true,
          fillColor: _fillColor(),
          contentPadding: _padding(),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          prefixIcon: prefix,
          prefixIconConstraints: prefixConstraints,
          suffixIcon: suffix,
          suffixIconConstraints: suffixConstraints,
        ),
      ),
    );

    if (margin != null) {
      field = Padding(padding: margin!, child: field);
    }

    if (alignment != null) {
      field = Align(alignment: alignment!, child: field);
    }

    return field;
  }

  Color _fillColor() {
    switch (variant) {
      case TextFormFieldVariant.FillRedA200:
        return const Color(0xFFFF5252);
      case TextFormFieldVariant.FillYellow900:
        return const Color(0xFFF57F17);
      case TextFormFieldVariant.FillBlue700:
        return const Color(0xFF1976D2);
      case TextFormFieldVariant.FillBluegray50:
      default:
        return const Color(0xFFECEFF1);
    }
  }

  EdgeInsets _padding() {
    switch (padding) {
      case TextFormFieldPadding.PaddingAll8:
        return const EdgeInsets.all(8);
      case TextFormFieldPadding.PaddingAll12:
      case TextFormFieldPadding.PaddingAll19:
        return const EdgeInsets.all(19);
      default:
        return const EdgeInsets.all(12);
    }
  }

  TextStyle _textStyle() {
    switch (fontStyle) {
      case TextFormFieldFontStyle.PoppinsRegular16:
      default:
        return const TextStyle(fontSize: 16);
    }
  }
}

