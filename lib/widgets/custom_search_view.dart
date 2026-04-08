import 'package:flutter/material.dart';

enum SearchViewShape { RoundedBorder10, CustomBorderTL6 }

enum SearchViewPadding { PaddingAll8, PaddingAll12, PaddingAll19 }

class CustomSearchView extends StatelessWidget {
  const CustomSearchView({
    Key? key,
    this.width,
    this.focusNode,
    this.controller,
    this.hintText,
    this.margin,
    this.shape,
    this.padding,
    this.alignment,
    this.prefix,
    this.prefixConstraints,
    this.suffix,
    this.suffixConstraints,
  }) : super(key: key);

  final double? width;
  final FocusNode? focusNode;
  final TextEditingController? controller;
  final String? hintText;
  final EdgeInsetsGeometry? margin;
  final SearchViewShape? shape;
  final SearchViewPadding? padding;
  final Alignment? alignment;
  final Widget? prefix;
  final BoxConstraints? prefixConstraints;
  final Widget? suffix;
  final BoxConstraints? suffixConstraints;

  @override
  Widget build(BuildContext context) {
    Widget field = SizedBox(
      width: width,
      child: TextField(
        focusNode: focusNode,
        controller: controller,
        decoration: InputDecoration(
          hintText: hintText,
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: _borderRadius(),
            borderSide: BorderSide.none,
          ),
          contentPadding: _padding(),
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

  BorderRadius _borderRadius() {
    switch (shape) {
      case SearchViewShape.RoundedBorder10:
        return BorderRadius.circular(10);
      case SearchViewShape.CustomBorderTL6:
        return const BorderRadius.only(
          topLeft: Radius.circular(6),
          topRight: Radius.circular(6),
        );
      default:
        return BorderRadius.circular(8);
    }
  }

  EdgeInsets _padding() {
    switch (padding) {
      case SearchViewPadding.PaddingAll12:
        return const EdgeInsets.all(12);
      case SearchViewPadding.PaddingAll19:
        return const EdgeInsets.all(19);
      case SearchViewPadding.PaddingAll8:
      default:
        return const EdgeInsets.all(8);
    }
  }
}

