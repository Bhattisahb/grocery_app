import 'package:flutter/material.dart';

enum IconButtonVariant {
  FillBlue7001e,
  FillRedA200,
  FillRedA20023,
  FillYellow900,
  OutlineBluegray800,
  FillTeal400,
  FillYellow90023,
  OutlineBlack9003d,
}

enum IconButtonShape {
  CircleBorder14,
  CircleBorder18,
  CircleBorder25,
  RoundedBorder8,
}

enum IconButtonPadding {
  PaddingAll2,
  PaddingAll5,
  PaddingAll10,
  PaddingAll13,
}

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({
    Key? key,
    this.height,
    this.width,
    this.margin,
    this.variant,
    this.shape,
    this.padding,
    this.alignment,
    this.onTap,
    required this.child,
  }) : super(key: key);

  final double? height;
  final double? width;
  final EdgeInsetsGeometry? margin;
  final IconButtonVariant? variant;
  final IconButtonShape? shape;
  final IconButtonPadding? padding;
  final Alignment? alignment;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    Widget button = InkWell(
      onTap: onTap,
      borderRadius: _borderRadius(),
      child: Container(
        height: height,
        width: width,
        padding: _padding(),
        decoration: BoxDecoration(
          color: _backgroundColor(context),
          borderRadius: _borderRadius(),
          border: _border(),
        ),
        child: Center(child: child),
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

  Color _backgroundColor(BuildContext context) {
    switch (variant) {
      case IconButtonVariant.FillBlue7001e:
        return const Color(0x1E1976D2);
      case IconButtonVariant.FillRedA200:
        return const Color(0xFFFF5252);
      case IconButtonVariant.FillRedA20023:
        return const Color(0x23FF5252);
      case IconButtonVariant.FillYellow900:
        return const Color(0xFFF57F17);
      case IconButtonVariant.OutlineBluegray800:
        return const Color(0x00FFFFFF);
      case IconButtonVariant.FillTeal400:
        return const Color(0xFF26A69A);
      case IconButtonVariant.FillYellow90023:
        return const Color(0x23F57F17);
      case IconButtonVariant.OutlineBlack9003d:
        return const Color(0x00FFFFFF);
      default:
        return Theme.of(context).colorScheme.surface;
    }
  }

  BorderRadius _borderRadius() {
    switch (shape) {
      case IconButtonShape.CircleBorder14:
        return BorderRadius.circular(14);
      case IconButtonShape.CircleBorder18:
        return BorderRadius.circular(18);
      case IconButtonShape.CircleBorder25:
        return BorderRadius.circular(25);
      case IconButtonShape.RoundedBorder8:
        return BorderRadius.circular(8);
      default:
        return BorderRadius.circular(8);
    }
  }

  EdgeInsets _padding() {
    switch (padding) {
      case IconButtonPadding.PaddingAll2:
        return const EdgeInsets.all(2);
      case IconButtonPadding.PaddingAll5:
        return const EdgeInsets.all(5);
      case IconButtonPadding.PaddingAll10:
        return const EdgeInsets.all(10);
      case IconButtonPadding.PaddingAll13:
        return const EdgeInsets.all(13);
      default:
        return const EdgeInsets.all(8);
    }
  }

  Border? _border() {
    switch (variant) {
      case IconButtonVariant.OutlineBluegray800:
        return Border.all(color: const Color(0xFF37474F), width: 1);
      case IconButtonVariant.OutlineBlack9003d:
        return Border.all(color: const Color(0x3D000000), width: 1);
      default:
        return null;
    }
  }
}

