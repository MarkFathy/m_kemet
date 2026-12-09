import 'package:material_ui/material_ui.dart';

extension SizedBoxHelper on num {
  SizedBox get szH => SizedBox(height: toDouble());
  SizedBox get szW => SizedBox(width: toDouble());
}
