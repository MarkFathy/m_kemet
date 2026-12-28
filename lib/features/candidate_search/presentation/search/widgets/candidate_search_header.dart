import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_active_filters_bar.dart';
import 'package:m_kemet/features/candidate_search/presentation/search/widgets/candidate_search_bar.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/widgets/notification_bell_button.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CandidateSearchHeader extends StatelessWidget {
  final TextEditingController searchController;

  const CandidateSearchHeader({required this.searchController, super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              S.of(context).employerSearchTitle,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.titleLarge,
            ),
          ),
          const NotificationBellButton(),
        ],
      ),
      const SizedBox(height: 12),
      CandidateSearchBar(controller: searchController),
      const CandidateActiveFiltersBar(),
      const SizedBox(height: 16),
    ],
  );
}
