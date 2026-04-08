import 'package:flutter/material.dart';

enum ButtonPadding { PaddingAll5, PaddingAll8, PaddingAll15 }

enum ButtonShape { CircleBorder12, RoundedBorder19, CustomBorderTL6 }

enum ButtonVariant { FillLightgreenA700 }

enum ButtonFontStyle { PoppinsRegular12, PoppinsMedium12, PoppinsRegular16 }

class CustomButton extends StatelessWidget {
  const CustomButton({
    Key? key,
    required this.text,
    this.width,
    this.margin,
    this.padding,
    this.shape,
    this.variant,
    this.fontStyle,
    this.alignment,
    this.prefixWidget,
    this.onTap,
  }) : super(key: key);

  final String text;
  final double? width;
  final EdgeInsetsGeometry? margin;
  final ButtonPadding? padding;
  final ButtonShape? shape;
  final ButtonVariant? variant;
  final ButtonFontStyle? fontStyle;
  final Alignment? alignment;
  final Widget? prefixWidget;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Widget button = SizedBox(
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: _padding(),
          backgroundColor: _backgroundColor(),
          shape: RoundedRectangleBorder(borderRadius: _borderRadius()),
        ),
        onPressed: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (prefixWidget != null) prefixWidget!,
            Text(
              text,
              style: _textStyle(),
            ),
          ],
        ),
      ),
    );

    if (margin != null) {
      button = Padding(padding: margin!, child: button);
    }

    if (alignment != null) {
      button = Align(alignment: alignment!, child: button);
    }

    return button;
  }

  EdgeInsets _padding() {
    switch (padding) {
      case ButtonPadding.PaddingAll5:
        return const EdgeInsets.all(5);
      case ButtonPadding.PaddingAll8:
        return const EdgeInsets.all(8);
      case ButtonPadding.PaddingAll15:
        return const EdgeInsets.all(15);
      default:
        return const EdgeInsets.all(10);
    }
  }

  BorderRadius _borderRadius() {
    switch (shape) {
      case ButtonShape.CircleBorder12:
        return BorderRadius.circular(12);
      case ButtonShape.RoundedBorder19:
        return BorderRadius.circular(19);
      case ButtonShape.CustomBorderTL6:
        return const BorderRadius.only(
          topLeft: Radius.circular(6),
          topRight: Radius.circular(6),
        );
      default:
        return BorderRadius.circular(8);
    }
  }

  Color? _backgroundColor() {
    switch (variant) {
      case ButtonVariant.FillLightgreenA700:
        return const Color(0xFF64DD17);
      default:
        return null;
    }
  }

  TextStyle _textStyle() {
    switch (fontStyle) {
      case ButtonFontStyle.PoppinsRegular12:
        return const TextStyle(fontSize: 12);
      case ButtonFontStyle.PoppinsMedium12:
        return const TextStyle(fontSize: 12, fontWeight: FontWeight.w500);
      case ButtonFontStyle.PoppinsRegular16:
        return const TextStyle(fontSize: 16);
      default:
        return const TextStyle(fontSize: 14);
    }
  }
}

