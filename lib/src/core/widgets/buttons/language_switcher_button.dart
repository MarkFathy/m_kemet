import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/app_cubit/app_bloc.dart';
import 'package:m_kemet/src/core/app_cubit/app_state.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/widgets/custom_snack_bar.dart';
import 'package:material_ui/material_ui.dart';

class LanguageSwitcherButton extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;

  const LanguageSwitcherButton({super.key, this.padding, this.backgroundColor});

  @override
  Widget build(BuildContext context) => BlocSelector<AppBloc, AppState, bool>(
    selector: (state) => state.locale.languageCode == 'ar',
    builder: (context, isArabic) => InkWell(
      onTap: () async {
        await context.read<AppBloc>().toggleLanguage();
        if (context.mounted) {
          CustomSnackBar.showSuccess(
            context,
            message: S.of(context).languageChangedMsg,
          );
        }
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding:
            padding ?? const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: backgroundColor ?? const Color(0xFFE2E8F0),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.language_rounded,
              color: AppColors.darkNavy,
              size: 18,
            ),
            6.szW,
            Text(
              isArabic ? 'EN' : 'عربي',
              style: getTextStyle().darkNavy.bold.s14,
            ),
          ],
        ),
      ),
    ),
  );
}
