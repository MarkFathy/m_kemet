import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/core/widgets/sheets/bottom_sheet_drag_handle.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showTargetCountriesSheet(
  BuildContext context, {
  required TextEditingController controller,
  required List<CountryEntity> countries,
}) {
  final bloc = context.read<JobSeekerProfileBloc>();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: context.colors.onPrimary,
    builder: (_) => BlocProvider<JobSeekerProfileBloc>.value(
      value: bloc,
      child: TargetCountriesSheet(controller: controller, countries: countries),
    ),
  );
}

/// Small stateful sheet host solely to own the live country search query.
class TargetCountriesSheet extends StatefulWidget {
  final TextEditingController controller;
  final List<CountryEntity> countries;

  const TargetCountriesSheet({
    required this.controller,
    required this.countries,
    super.key,
  });

  @override
  State<TargetCountriesSheet> createState() => _TargetCountriesSheetState();
}

class _TargetCountriesSheetState extends State<TargetCountriesSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = _query.trim().toLowerCase();
    final filtered = normalizedQuery.isEmpty
        ? widget.countries
        : widget.countries
              .where((c) => c.name.toLowerCase().contains(normalizedQuery))
              .toList();

    final viewInsets = MediaQuery.viewInsetsOf(context).bottom;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final maxHeight = (screenHeight - viewInsets - 48).clamp(
      240.0,
      screenHeight * 0.75,
    );

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: viewInsets),
        child: SizedBox(
          height: maxHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              children: [
                const BottomSheetDragHandle(),
                12.szH,
                Text(
                  S.of(context).targetCountriesLabel,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                16.szH,
                DefaultTextField(
                  hint: S.of(context).searchCountryHint,
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: context.colors.onSurfaceVariant,
                    size: 20,
                  ),
                  onChanged: (val) => setState(() => _query = val ?? ''),
                ),
                12.szH,
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            S.of(context).noCountryFound,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        )
                      : BlocSelector<
                          JobSeekerProfileBloc,
                          JobSeekerProfileState,
                          List<CountryEntity>
                        >(
                          selector: (s) => s.selectedTargetCountries,
                          builder: (context, selectedCountries) =>
                              CustomScrollView(
                                physics: const BouncingScrollPhysics(),
                                slivers: [
                                  SliverList.builder(
                                    itemCount: filtered.length,
                                    itemBuilder: (context, index) {
                                      final item = filtered[index];
                                      final isChecked = selectedCountries.any(
                                        (c) => c.id == item.id,
                                      );
                                      return CheckboxListTile(
                                        dense: true,
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                              horizontal: 4,
                                            ),
                                        activeColor: context.colors.primary,
                                        title: Row(
                                          children: [
                                            if (item.flag != null &&
                                                item.flag!.isNotEmpty) ...[
                                              Text(
                                                item.flag!,
                                                style: context
                                                    .textTheme
                                                    .titleMedium,
                                              ),
                                              8.szW,
                                            ],
                                            Expanded(
                                              child: Text(
                                                item.name,
                                                style: isChecked
                                                    ? context
                                                          .textTheme
                                                          .titleSmall
                                                          ?.copyWith(
                                                            fontWeight:
                                                                FontWeight.w700,
                                                          )
                                                    : context
                                                          .textTheme
                                                          .bodyMedium
                                                          ?.copyWith(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        value: isChecked,
                                        onChanged: (_) => context
                                            .read<JobSeekerProfileBloc>()
                                            .add(
                                              JobSeekerProfileEvent
                                                  .targetCountryToggled(item),
                                            ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                        ),
                ),
                12.szH,
                CustomButton(
                  text: S.of(context).continueAction,
                  onPressed: () {
                    final updatedSelected = context
                        .read<JobSeekerProfileBloc>()
                        .state
                        .selectedTargetCountries;
                    widget.controller.text = updatedSelected
                        .map((c) => c.name)
                        .join(', ');
                    Navigator.pop(context);
                  },
                  backgroundColor: context.colors.primary,
                  textStyle: context.textTheme.titleMedium?.copyWith(
                    color: context.colors.onPrimary,
                    fontWeight: FontWeight.w700,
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
