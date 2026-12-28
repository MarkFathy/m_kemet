import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/utils/validators.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CandidateRegisterFields extends StatelessWidget {
  final TextEditingController countryController;
  final TextEditingController dobController;
  final TextEditingController genderController;
  final VoidCallback onCountryTap;
  final VoidCallback onDobTap;
  final VoidCallback onGenderTap;

  const CandidateRegisterFields({
    required this.countryController,
    required this.dobController,
    required this.genderController,
    required this.onCountryTap,
    required this.onDobTap,
    required this.onGenderTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final iconColor = context.colors.onSurfaceVariant;
    final arrowColor = context.colors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        16.szH,

        // Current Country
        DefaultTextField(
          controller: countryController,
          label: s.currentCountryLabel,
          hint: s.currentCountryHint,
          readOnly: true,
          onTap: onCountryTap,
          prefixIcon: Icon(
            Icons.public_rounded,
            color: iconColor,
            size: 20,
          ),
          suffixIcon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: arrowColor,
            size: 24,
          ),
          validator: (value) => Validators.validateEmpty(
            value,
            message: s.currentCountryHint,
          ),
        ),

        16.szH,

        // Date of Birth
        DefaultTextField(
          controller: dobController,
          label: s.dateOfBirthLabel,
          hint: s.dateOfBirthHint,
          readOnly: true,
          onTap: onDobTap,
          prefixIcon: Icon(
            Icons.calendar_today_rounded,
            color: iconColor,
            size: 20,
          ),
          suffixIcon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: arrowColor,
            size: 24,
          ),
          validator: (value) => Validators.validateEmpty(
            value,
            message: s.dateOfBirthHint,
          ),
        ),

        16.szH,

        // Gender Selection
        DefaultTextField(
          controller: genderController,
          label: s.genderLabel,
          hint: s.genderHint,
          readOnly: true,
          onTap: onGenderTap,
          prefixIcon: Icon(
            Icons.wc_rounded,
            color: iconColor,
            size: 20,
          ),
          suffixIcon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: arrowColor,
            size: 24,
          ),
          validator: (value) =>
              Validators.validateEmpty(value, message: s.genderHint),
        ),
      ],
    );
  }
}
