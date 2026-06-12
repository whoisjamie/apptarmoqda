import 'package:flutter/material.dart';

abstract final class AppRadius {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double card = lg;
  static const double button = lg;
  static const double xl = 28;
  static const double pill = 999;

  static BorderRadius circular(double value) => BorderRadius.circular(value);
}
