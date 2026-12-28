import 'package:flutter/services.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/features/job_seeker/domain/utils/arab_currencies.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/searchable_single_select_sheet.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class SalaryCurrencyField extends StatelessWidget {
  final TextEditingController controller;
  final ArabCurrency selectedCurrency;
  final ValueChanged<ArabCurrency> onCurrencySelected;

  const SalaryCurrencyField({
    required this.controller,
    required this.selectedCurrency,
    required this.onCurrencySelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return DefaultTextField(
      controller: controller,
      label: s.expectedSalaryLabel,
      hint: s.expectedSalaryAmountHint,
      inputType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[0-9.]'))],
      prefixIcon: Icon(
        Icons.attach_money_rounded,
        color: context.colors.onSurfaceVariant,
        size: 20,
      ),
      suffixIcon: Padding(
        padding: const EdgeInsetsDirectional.only(end: 6),
        child: InkWell(
          onTap: () => showSearchableSingleSelectSheet<ArabCurrency>(
            context,
            title: s.salaryCurrencyLabel,
            items: ArabCurrencies.all,
            searchHint: s.searchCurrencyHint,
            emptyText: s.noSearchResultsFound,
            showDividers: true,
            leadingEmojiBuilder: (c) => c.flag,
            labelBuilder: (c) => c.localizedName(isArabic: isArabic),
            subtitleBuilder: (c) =>
                '${c.localizedCountry(isArabic: isArabic)} - ${c.code}',
            isSelected: (c) => c.code == selectedCurrency.code,
            filterMatcher: (c, q) =>
                c.nameAr.contains(q) ||
                c.nameEn.toLowerCase().contains(q) ||
                c.countryAr.contains(q) ||
                c.countryEn.toLowerCase().contains(q) ||
                c.code.toLowerCase().contains(q),
            onSelected: onCurrencySelected,
          ),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: context.colors.secondaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  selectedCurrency.flag,
                  style: context.textTheme.bodyMedium,
                ),
                4.szW,
                Text(
                  selectedCurrency.localizedName(isArabic: isArabic),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                2.szW,
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: context.colors.primary,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
