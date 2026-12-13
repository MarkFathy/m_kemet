import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/custom_snack_bar.dart';
import 'package:material_ui/material_ui.dart';

/// Primary CTA button on the Company Detail screen.
///
/// Designed to match [CandidateDetailActionBar] and allow wiring a backend
/// apply/contact endpoint in a single place when ready.
class CompanyDetailActionBar extends StatelessWidget {
  final VoidCallback? onApplyPressed;

  const CompanyDetailActionBar({this.onApplyPressed, super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed:
          onApplyPressed ??
          () => CustomSnackBar.showInfo(
            context,
            message: S.of(context).applyToCompanyComingSoon,
          ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.darkNavy,
        foregroundColor: AppColors.whiteColor,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.send_rounded, size: 18, color: AppColors.whiteColor),
          8.szW,
          Flexible(
            child: Text(
              S.of(context).applyToCompanyAction,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: getTextStyle().whiteColor.w700.s14,
            ),
          ),
        ],
      ),
    ),
  );
}
