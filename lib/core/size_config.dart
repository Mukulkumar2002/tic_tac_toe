import 'package:flutter/widgets.dart';

/// Simple utility to provide percentage-based sizing
class SizeConfig {
  static late MediaQueryData _mq;
  static late double screenWidth;
  static late double screenHeight;
  static late double blockWidth;
  static late double blockHeight;

  static void init(BuildContext context) {
    _mq = MediaQuery.of(context);
    screenWidth = _mq.size.width;
    screenHeight = _mq.size.height;
    blockWidth = screenWidth / 100;
    blockHeight = screenHeight / 100;
  }

  /// percent of width
  static double w(double percent) => blockWidth * percent;

  /// percent of height
  static double h(double percent) => blockHeight * percent;

  /// percent of width used for scalable text
  static double sp(double percent) => blockWidth * percent;
}
