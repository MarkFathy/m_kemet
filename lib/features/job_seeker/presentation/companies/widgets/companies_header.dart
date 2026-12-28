import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_state.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/widgets/notification_bell_button.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class CompaniesHeader extends StatelessWidget {
  const CompaniesHeader({super.key});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Flexible(
        child: Text(
          S.of(context).companiesTitle,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.titleLarge,
        ),
      ),
      BlocSelector<CompaniesBloc, CompaniesState, int?>(
        selector: (state) =>
            state.totalCompanies ??
            (state.companies.isNotEmpty ? state.companies.length : null),
        builder: (context, totalCount) {
          if (totalCount == null || totalCount <= 0) {
            return const SizedBox.shrink();
          }
          return Container(
            margin: const EdgeInsetsDirectional.only(start: 8),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: context.colors.secondaryContainer,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              S.of(context).companiesCountBadge(totalCount),
              style: context.textTheme.labelMedium,
            ),
          );
        },
      ),
      const Spacer(),
      8.szW,
      const NotificationBellButton(),
    ],
  );
}
