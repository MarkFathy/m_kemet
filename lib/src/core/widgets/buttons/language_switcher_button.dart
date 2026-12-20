import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/src/core/bloc/app_bloc.dart';
import 'package:m_kemet/src/core/bloc/app_state.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:material_ui/material_ui.dart';

class LanguageSwitcherButton extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;

  const LanguageSwitcherButton({super.key, this.padding, this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocSelector<AppBloc, AppState, bool>(
      selector: (state) => state.locale.languageCode == 'ar',
      builder: (context, isArabic) => InkWell(
        onTap: () => context.read<AppBloc>().toggleLanguage(),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding:
              padding ??
              const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color:
                backgroundColor ?? theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.language_rounded,
                color: theme.colorScheme.primary,
                size: 18,
              ),
              6.szW,
              Text(
                isArabic ? 'EN' : 'عربي',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
