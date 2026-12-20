import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/src/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:material_ui/material_ui.dart';

class CountrySelectionBottomSheet extends StatefulWidget {
  final List<CountryEntity> countries;
  final bool isLoading;
  final int? selectedCountryId;
  final ValueChanged<CountryEntity> onSelect;

  const CountrySelectionBottomSheet({
    super.key,
    required this.countries,
    required this.isLoading,
    required this.onSelect,
    this.selectedCountryId,
  });

  static Future<void> show(
    BuildContext context, {
    required List<CountryEntity> countries,
    required bool isLoading,
    required ValueChanged<CountryEntity> onSelect,
    int? selectedCountryId,
  }) => showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: Colors.white,
    builder: (context) => CountrySelectionBottomSheet(
      countries: countries,
      isLoading: isLoading,
      selectedCountryId: selectedCountryId,
      onSelect: onSelect,
    ),
  );

  @override
  State<CountrySelectionBottomSheet> createState() =>
      _CountrySelectionBottomSheetState();
}

class _CountrySelectionBottomSheetState
    extends State<CountrySelectionBottomSheet> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.countries
        .where((c) => c.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Container(
          height: MediaQuery.sizeOf(context).height * 0.7,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.switchActiveTrack,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              12.szH,
              Text(
                S.of(context).currentCountryLabel,
                style: context.textTheme.titleLarge?.copyWith(fontSize: 18),
              ),
              16.szH,

              // Search Field
              DefaultTextField(
                hint: S.of(context).searchCountryHint,
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppColors.greyColor,
                  size: 20,
                ),
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val ?? '';
                  });
                },
              ),

              12.szH,

              if (widget.isLoading)
                const Expanded(child: AppProgressIndicator.centered())
              else
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            S.of(context).noCountryFound,
                            style: context.textTheme.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
                          ),
                        )
                      : ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final country = filtered[index];
                            final isSelected =
                                widget.selectedCountryId == country.id;
                            return ListTile(
                              dense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              leading: country.flag != null
                                  ? Text(
                                      country.flag!,
                                      style: const TextStyle(fontSize: 22),
                                    )
                                  : null,
                              title: Text(
                                country.name,
                                style: isSelected
                                    ? context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 15)
                                    : context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 15),
                              ),
                              trailing: isSelected
                                  ? const Icon(
                                      Icons.check_circle_rounded,
                                      color: AppColors.darkNavy,
                                    )
                                  : null,
                              onTap: () {
                                widget.onSelect(country);
                                Navigator.pop(context);
                              },
                            );
                          },
                        ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
