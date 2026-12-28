import 'dart:io';

import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/widgets/media/cached_avatar.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class JobSeekerHeroCard extends StatelessWidget {
  final String name;
  final String? avatar;
  final File? localAvatarFile;
  final String? professionTitle;

  const JobSeekerHeroCard({
    required this.name,
    super.key,
    this.avatar,
    this.localAvatarFile,
    this.professionTitle,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.outline),
    ),
    child: Row(
      spacing: 14,
      children: [
        CachedAvatar(
          size: 68,
          imageUrl: avatar,
          localFile: localAvatarFile,
          fallbackIconSize: 36,
          enableFullScreenPreview: true,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: [
              Text(
                name.isNotEmpty ? name : '—',
                style: context.textTheme.titleLarge,
                overflow: TextOverflow.ellipsis,
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: context.colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  professionTitle?.isNotEmpty ?? false
                      ? professionTitle!
                      : S.of(context).candidateDefaultRole,
                  style: context.textTheme.labelMedium,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
