import 'package:flutter/material.dart';

/// Corner radius tokens matching Figma `--sds-size-radius-*` system.
abstract final class AppRadius {
  static const double none = 0.0;
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double pill = 999.0;

  static const BorderRadius zero = BorderRadius.zero;
  static const BorderRadius card = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius productImage = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius button = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius input = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius chip = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius badge = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius sheetTop = BorderRadius.vertical(
    top: Radius.circular(xl),
  );
  static const BorderRadius dialog = BorderRadius.all(Radius.circular(md));
  static const BorderRadius full = BorderRadius.all(Radius.circular(pill));
}
