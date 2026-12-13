import 'dart:async';

import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/app_sizes.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/widgets/app_progress_indicator.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/empty_state.dart';
import 'package:m_kemet/src/core/widgets/internet_restore_listener.dart';
import 'package:m_kemet/src/core/widgets/network_error_widget.dart';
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
    backgroundColor: AppColors.pageBg,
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
                  style: getTextStyle().darkNavy.w700.s20,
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
        color: AppColors.darkNavy,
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
      color: AppColors.darkNavy,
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
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.borderGrey),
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
                color: AppColors.softBlueBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: item.employerLogo != null && item.employerLogo!.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        item.employerLogo!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.business_rounded,
                              color: AppColors.darkNavy,
                              size: 22,
                            ),
                      ),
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
                    style: getTextStyle().darkNavy.w600.s16,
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
                            style: getTextStyle().greyColor.w400.s12,
                          ),
                        if (item.createdAt != null && item.initiatedBy != null)
                          Text(
                            ' • ',
                            style: getTextStyle().greyColor.w400.s12,
                          ),
                        if (item.initiatedBy != null)
                          Flexible(
                            child: Text(
                              item.initiatedBy == 'candidate'
                                  ? S.of(context).applicationInitiatedByCandidate
                                  : S.of(context).applicationInitiatedByCompany,
                              style: getTextStyle().steelBlue.w500.s12,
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
              color: AppColors.pageBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              item.message!,
              style: getTextStyle().darkNavy.w400.s13.copyWith(height: 1.4),
            ),
          ),
        ],
      ],
    ),
  );

  Widget _buildStatusBadge(String? status) {
    final cleanStatus = (status ?? 'pending').toLowerCase();
    var bg = AppColors.warningBg;
    var color = AppColors.warningAmber;
    var label = S.of(context).statusPending;

    if (cleanStatus == 'accepted' || cleanStatus == 'approved') {
      bg = AppColors.successBg;
      color = AppColors.successGreen;
      label = S.of(context).statusApproved;
    } else if (cleanStatus == 'rejected') {
      bg = AppColors.errorBg;
      color = AppColors.errorRed;
      label = S.of(context).statusRejected;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: getTextStyle().w600.s12.copyWith(color: color)),
    );
  }
}
