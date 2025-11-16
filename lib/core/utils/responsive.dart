import 'package:flutter/material.dart';

class Responsive {
  static double w(BuildContext context) => MediaQuery.of(context).size.width;
  static double h(BuildContext context) => MediaQuery.of(context).size.height;

  static double pad(BuildContext context) => w(context) < 360 ? 12 : 16;
  static double avatarSize(BuildContext context) => w(context) < 360 ? 40 : 56;
  static TextTheme textTheme(BuildContext context) =>
      Theme.of(context).textTheme.apply(fontSizeFactor: MediaQuery.of(context).textScaleFactor.clamp(0.9, 1.2));
}