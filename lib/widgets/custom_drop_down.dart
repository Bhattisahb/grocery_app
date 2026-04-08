import 'package:flutter/material.dart';
import 'package:grocery_app/data/models/selectionPopupModel/selection_popup_model.dart';

enum DropDownPadding { PaddingAll4 }

enum DropDownFontStyle { PoppinsMedium14 }

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    Key? key,
    this.width,
    this.focusNode,
    this.icon,
    this.hintText,
    this.margin,
    this.padding,
    this.fontStyle,
    this.prefix,
    this.prefixConstraints,
    required this.items,
    this.onChanged,
  }) : super(key: key);

  final double? width;
  final FocusNode? focusNode;
  final Widget? icon;
  final String? hintText;
  final EdgeInsetsGeometry? margin;
  final DropDownPadding? padding;
  final DropDownFontStyle? fontStyle;
  final Widget? prefix;
  final BoxConstraints? prefixConstraints;
  final List<SelectionPopupModel> items;
  final ValueChanged<SelectionPopupModel?>? onChanged;

  @override
  Widget build(BuildContext context) {
    Widget dropdown = SizedBox(
      width: width,
      child: DropdownButtonFormField<SelectionPopupModel>(
        icon: icon ?? const Icon(Icons.arrow_drop_down),
        decoration: InputDecoration(
          contentPadding: _padding(),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          prefixIcon: prefix,
          prefixIconConstraints: prefixConstraints,
        ),
        hint: Text(
          hintText ?? '',
          style: _textStyle(),
        ),
        items: items
            .map((SelectionPopupModel item) => DropdownMenuItem(
                  value: item,
                  child: Text(item.title, style: _textStyle()),
                ))
            .toList(),
        onChanged: onChanged,
      ),
    );

    if (margin != null) {
      dropdown = Padding(padding: margin!, child: dropdown);
    }

    return dropdown;
  }

  EdgeInsets _padding() {
    switch (padding) {
      case DropDownPadding.PaddingAll4:
      default:
        return const EdgeInsets.all(4);
    }
  }

  TextStyle _textStyle() {
    switch (fontStyle) {
      case DropDownFontStyle.PoppinsMedium14:
      default:
        return const TextStyle(fontSize: 14);
    }
  }
}

