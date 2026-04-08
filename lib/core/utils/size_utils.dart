import 'dart:ui';

import 'package:flutter/material.dart';

// Basic size helpers used by the generated UI. These are intentionally simple
// so the UI renders without relying on missing generator utilities.
Size size =
    WidgetsBinding.instance.platformDispatcher.views.first.physicalSize /
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;

double getHorizontalSize(double px) => px;

double getVerticalSize(double px) => px;

double getSize(double px) => px;

double getFontSize(double px) => px;

EdgeInsets getPadding({
  double? all,
  double left = 0,
  double top = 0,
  double right = 0,
  double bottom = 0,
}) {
  if (all != null) {
    return EdgeInsets.all(all);
  }
  return EdgeInsets.fromLTRB(left, top, right, bottom);
}

EdgeInsets getMargin({
  double? all,
  double left = 0,
  double top = 0,
  double right = 0,
  double bottom = 0,
}) {
  if (all != null) {
    return EdgeInsets.all(all);
  }
  return EdgeInsets.fromLTRB(left, top, right, bottom);
}

Widget getDefaultWidget() => const SizedBox.shrink();

