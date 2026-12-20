import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/connectivity/internet_restore_listener.dart';
import 'package:m_kemet/src/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/src/core/widgets/feedback/empty_state.dart';
import 'package:m_kemet/src/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/src/core/widgets/layout/app_scaffold.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/contact_request_model.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_my_contact_requests_usecase.dart';
import 'package:material_ui/material_ui.dart';

class MyContactRequestsScreen extends StatefulWidget {
  const MyContactRequestsScreen({super.key});

  @override
  State<MyContactRequestsScreen> createState() =>
      _MyContactRequestsScreenState();
}

class _MyContactRequestsScreenState extends State<MyContactRequestsScreen>
    with InternetRestoreListener {
  bool _isLoading = true;
  String? _errorMessage;
  List<ContactRequestModel> _requests = [];

  @override
  void initState() {
    super.initState();
    unawaited(_fetchRequests());
    listenForInternetRestore(() => unawaited(_fetchRequests()));
  }

  Future<void> _fetchRequests() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final result = await sl<GetMyContactRequestsUseCase>()();
    if (!mounted) return;

    result.fold(
      (failure) {
        setState(() {
          _isLoading = false;
          _errorMessage = failure.serverException.message;
        });
      },
      (data) {
        setState(() {
          _isLoading = false;
          _requests = data;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) => AppScaffold(
    safeTop: true,
    backgroundColor: context.colors.surface,
    body: Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.pW12,
            vertical: AppPadding.pH12,
          ),
          child: Row(
            children: [
              const CustomBackButton(),
              12.szW,
              Expanded(
                child: Text(
                  S.of(context).companyContactRequestsTitle,
                  style: context.textTheme.titleLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),

        // Content
        Expanded(child: _buildBody()),
      ],
    ),
  );

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: AppProgressIndicator());
    }

    if (_errorMessage != null) {
      return NetworkErrorWidget(onRetry: _fetchRequests);
    }

    if (_requests.isEmpty) {
      return RefreshIndicator(
        onRefresh: _fetchRequests,
        color: context.colors.primary,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: EmptyState(
                icon: Icons.mark_email_read_outlined,
                title: S.of(context).noContactRequestsCurrently,
                subtitle: S.of(context).noContactRequestsSub,
              ),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchRequests,
      color: context.colors.primary,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppPadding.pW12,
          vertical: AppPadding.pH12,
        ),
        itemCount: _requests.length,
        separatorBuilder: (context, index) => 12.szH,
        itemBuilder: (context, index) {
          final item = _requests[index];
          return _buildRequestCard(item);
        },
      ),
    );
  }

  Widget _buildRequestCard(ContactRequestModel item) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: context.colors.onPrimary,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: context.colors.outline),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: context.colors.secondaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: item.employerLogo != null && item.employerLogo!.isNotEmpty
                  ? Builder(
                      builder: (context) {
                        final cacheSize =
                            (44 * MediaQuery.devicePixelRatioOf(context))
                                .round()
                                .clamp(44, 256);
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CachedNetworkImage(
                            imageUrl: item.employerLogo!,
                            width: 44,
                            height: 44,
                            memCacheWidth: cacheSize,
                            memCacheHeight: cacheSize,
                            maxWidthDiskCache: cacheSize,
                            maxHeightDiskCache: cacheSize,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => const Icon(
                              Icons.business_rounded,
                              color: AppColors.darkNavy,
                              size: 22,
                            ),
                            errorWidget: (context, url, error) => const Icon(
                              Icons.business_rounded,
                              color: AppColors.darkNavy,
                              size: 22,
                            ),
                          ),
                        );
                      },
                    )
                  : const Icon(
                      Icons.business_rounded,
                      color: AppColors.darkNavy,
                      size: 22,
                    ),
            ),
            12.szW,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.employerName ??
                        S.of(context).companyContactRequestFallback,
                    style: context.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (item.createdAt != null || item.initiatedBy != null) ...[
                    4.szH,
                    Row(
                      children: [
                        if (item.createdAt != null)
                          Text(
                            item.createdAt!.split('T').first,
                            style: context.textTheme.bodySmall,
                          ),
                        if (item.createdAt != null && item.initiatedBy != null)
                          Text(
                            ' • ',
                            style: context.textTheme.bodySmall,
                          ),
                        if (item.initiatedBy != null)
                          Flexible(
                            child: Text(
                              item.initiatedBy == 'candidate'
                                  ? S.of(context).applicationInitiatedByCandidate
                                  : S.of(context).applicationInitiatedByCompany,
                              style: context.textTheme.bodySmall?.copyWith(color: context.colors.secondary, fontWeight: FontWeight.w500),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            _buildStatusBadge(item.status),
          ],
        ),
        if (item.message != null && item.message!.trim().isNotEmpty) ...[
          12.szH,
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              item.message!,
              style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w400, height: 1.4),
            ),
          ),
        ],
      ],
    ),
  );

  Widget _buildStatusBadge(String? status) {
    final cleanStatus = (status ?? 'pending').toLowerCase();
    var bg = context.statusColors.warningContainer;
    var color = context.statusColors.warning;
    var label = S.of(context).statusPending;

    if (cleanStatus == 'accepted' || cleanStatus == 'approved') {
      bg = context.statusColors.successContainer;
      color = context.statusColors.success;
      label = S.of(context).statusApproved;
    } else if (cleanStatus == 'rejected') {
      bg = context.colors.errorContainer;
      color = context.colors.error;
      label = S.of(context).statusRejected;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: context.textTheme.labelMedium?.copyWith(color: color)),
    );
  }
}
