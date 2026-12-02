import 'package:flutter/widgets.dart';

/// Numeric extension for zero-boilerplate spacing: `16.height`, `12.width`.
extension SizeBox on num {
  SizedBox get height => SizedBox(height: toDouble());
  SizedBox get width => SizedBox(width: toDouble());
}
