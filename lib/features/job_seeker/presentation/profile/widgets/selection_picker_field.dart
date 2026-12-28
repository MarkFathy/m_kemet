import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:material_ui/material_ui.dart';

class SelectionPickerField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData prefixIcon;
  final VoidCallback onTap;

  const SelectionPickerField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) => DefaultTextField(
    controller: controller,
    label: label,
    hint: hint,
    readOnly: true,
    onTap: onTap,
    prefixIcon: Icon(
      prefixIcon,
      color: context.colors.onSurfaceVariant,
      size: 20,
    ),
    suffixIcon: Icon(
      Icons.keyboard_arrow_down_rounded,
      color: context.colors.primary,
      size: 24,
    ),
  );
}
