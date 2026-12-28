import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/core/widgets/sheets/bottom_sheet_drag_handle.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:material_ui/material_ui.dart';

class CountrySelectionBottomSheet extends StatefulWidget {
  final List<CountryEntity> countries;
  final bool isLoading;
  final int? selectedCountryId;
  final ValueChanged<CountryEntity> onSelect;

  const CountrySelectionBottomSheet({
    required this.countries,
    required this.isLoading,
    required this.onSelect,
    super.key,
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
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppCircular.r20),
      ),
    ),
    backgroundColor: context.colors.surfaceContainerLowest,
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
    final s = S.of(context);
    final query = _searchQuery.toLowerCase();
    final filtered = widget.countries
        .where((c) => c.name.toLowerCase().contains(query))
        .toList();

    final viewInsets = MediaQuery.viewInsetsOf(context).bottom;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final maxHeight = (screenHeight - viewInsets - 48).clamp(
      240.0,
      screenHeight * 0.7,
    );

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: viewInsets),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
            children: [
              const BottomSheetDragHandle(),
              12.szH,
              Text(
                s.currentCountryLabel,
                style: context.textTheme.titleLarge,
              ),
              16.szH,

              // Search Field
              DefaultTextField(
                hint: s.searchCountryHint,
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: context.colors.onSurfaceVariant,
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
                            s.noCountryFound,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        )
                      : CustomScrollView(
                          physics: const BouncingScrollPhysics(),
                          slivers: [
                            SliverList.builder(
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
                                          style: context.textTheme.headlineSmall,
                                        )
                                      : null,
                                  title: Text(
                                    country.name,
                                    style: context.textTheme.titleMedium
                                        ?.copyWith(
                                          fontWeight: isSelected
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                        ),
                                  ),
                                  trailing: isSelected
                                      ? Icon(
                                          Icons.check_circle_rounded,
                                          color: context.colors.primary,
                                        )
                                      : null,
                                  onTap: () {
                                    widget.onSelect(country);
                                    Navigator.pop(context);
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                ),
            ],
          ),
          ),
        ),
      ),
    );
  }
}
