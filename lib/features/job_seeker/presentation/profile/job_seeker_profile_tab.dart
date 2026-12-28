import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/job_seeker_details_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/job_seeker_hero_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/widgets/job_seeker_profile_header.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/job_seeker_skeleton_dummies.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class JobSeekerProfileTab extends StatelessWidget {
  const JobSeekerProfileTab({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<AuthBloc, AuthState>(
    buildWhen: (previous, current) =>
        previous.user != current.user || previous.status != current.status,
    builder: (context, authState) {
      final user = authState.user;
      final isLoading = authState.status == AuthStatus.loading && user == null;

      final name = isLoading ? JobSeekerSkeletonDummies.profileName : (user?.name ?? '');
      final email =
          isLoading ? JobSeekerSkeletonDummies.profileEmail : (user?.email ?? '');
      final phone =
          isLoading ? JobSeekerSkeletonDummies.profilePhone : (user?.phone ?? '');

      final countryName = user?.countryName ?? '';
      final countryFlag = user?.countryFlag ?? '';
      final countryDisplay = isLoading
          ? JobSeekerSkeletonDummies.profileCountry
          : (countryFlag.isNotEmpty
                ? '$countryName $countryFlag'
                : countryName);

      final gender =
          isLoading ? JobSeekerSkeletonDummies.profileGender : (user?.gender ?? '');

      return BlocBuilder<JobSeekerProfileBloc, JobSeekerProfileState>(
        buildWhen: (previous, current) =>
            previous.profileDetail != current.profileDetail ||
            previous.uploadedPersonalPhoto != current.uploadedPersonalPhoto ||
            previous.localPersonalPhotoPath != current.localPersonalPhotoPath ||
            previous.selectedProfession != current.selectedProfession,
        builder: (context, profileState) {
          // Priority:
          // 1. User avatar if provided by auth profile
          // 2. Personal photo uploaded in job form (uploadedPersonalPhoto)
          // 3. Document of type 'personal_photo' in profileDetail
          final personalPhotoDoc =
              profileState.uploadedPersonalPhoto ??
              profileState.profileDetail?.documents
                  .where((d) => d.documentType == 'personal_photo')
                  .firstOrNull;

          final remotePhotoUrl = isLoading
              ? null
              : ((user?.avatar != null && user!.avatar!.isNotEmpty)
                    ? user.avatar
                    : (personalPhotoDoc?.fileUrl ??
                          personalPhotoDoc?.filePath));

          final localPhotoPath = profileState.localPersonalPhotoPath;
          final localPhotoFile =
              (!isLoading &&
                  localPhotoPath != null &&
                  localPhotoPath.isNotEmpty)
              ? File(localPhotoPath)
              : null;

          final professionTitle = isLoading
              ? JobSeekerSkeletonDummies.profileProfession
              : (profileState.selectedProfession?.name ??
                    profileState.profileDetail?.subSpecialization);

          return RefreshIndicator(
            onRefresh: () async {
              final profileBloc = context.read<JobSeekerProfileBloc>()
                ..add(const JobSeekerProfileEvent.initialLoadRequested());
              await Future.wait([
                context.read<AuthBloc>().getProfile(),
                profileBloc.stream.firstWhere(
                  (s) => s.profileFetchStatus != LoadingStatus.loading,
                ),
              ]);
            },
            color: context.colors.primary,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Bar Header
                  const JobSeekerProfileHeader(),

                  16.szH,

                  Skeletonizer(
                    enabled: isLoading,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 16,
                      children: [
                        // 1. User Hero Summary Card (With personal photo from form & title)
                        JobSeekerHeroCard(
                          name: name,
                          avatar: remotePhotoUrl,
                          localAvatarFile: localPhotoFile,
                          professionTitle: professionTitle,
                        ),

                        // 2. Candidate Profile Information Card (بيانات الحساب والملف الشخصي)
                        JobSeekerDetailsCard(
                          name: name,
                          phone: phone,
                          email: email,
                          countryDisplay: countryDisplay,
                          gender: gender,
                        ),
                      ],
                    ),
                  ),

                  100.szH,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
