import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class BottomSheetDragHandle extends StatelessWidget {
  final double width;
  final double height;

  const BottomSheetDragHandle({
    super.key,
    this.width = 40,
    this.height = 4,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    height: height,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.outline,
        borderRadius: BorderRadius.circular(height / 2),
      ),
    ),
  );
}
