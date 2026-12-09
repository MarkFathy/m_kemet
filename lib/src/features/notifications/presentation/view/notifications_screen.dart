import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/app_sizes.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/confirm_action_bottom_sheet.dart';
import 'package:m_kemet/src/core/widgets/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/internet_restore_listener.dart';
import 'package:m_kemet/src/core/widgets/network_error_widget.dart';
import 'package:m_kemet/src/features/notifications/domain/entities/notification_entity.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_event.dart';
import 'package:m_kemet/src/features/notifications/presentation/bloc/notifications_state.dart';
import 'package:m_kemet/src/features/notifications/presentation/widgets/notification_card.dart';
import 'package:m_kemet/src/features/notifications/presentation/widgets/notification_detail_bottom_sheet.dart';
import 'package:m_kemet/src/features/notifications/presentation/widgets/notification_filter_chip.dart';
import 'package:m_kemet/src/features/notifications/presentation/widgets/notifications_empty_card.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with InternetRestoreListener {
  late final NotificationsBloc _bloc;

  @override
  void initState() {
    super.initState();
    // Load once per screen open instead of on every build.
    _bloc = sl<NotificationsBloc>();
    unawaited(_bloc.loadNotifications());
    listenForInternetRestore(() => unawaited(_bloc.loadNotifications()));
  }

  @override
  Widget build(BuildContext context) =>
      BlocProvider.value(value: _bloc, child: const _NotificationsView());
}

class _NotificationsView extends StatelessWidget {
  const _NotificationsView();

  void _showDeleteAllConfirmation(BuildContext context) {
    showConfirmActionBottomSheet(
      context,
      icon: Icons.delete_sweep_rounded,
      iconBgColor: AppColors.errorBg,
      iconColor: AppColors.errorRed,
      title: S.of(context).notificationsDeleteAllTitle,
      message: S.of(context).notificationsDeleteAllMsg,
      cancelLabel: S.of(context).cancel,
      confirmLabel: S.of(context).notificationsDeleteAllConfirm,
      confirmColor: AppColors.errorRed,
      onConfirm: () {
        context.read<NotificationsBloc>().add(
          const NotificationsDeleteAllRequested(),
        );
      },
    );
  }

  void _onNotificationTap(BuildContext context, NotificationEntity item) {
    if (!item.isRead) {
      context.read<NotificationsBloc>().add(
        NotificationsMarkReadRequested(item.id),
      );
    }
    unawaited(
      NotificationDetailBottomSheet.show(context, item.copyWith(isRead: true)),
    );
  }

  void _onDeleteNotification(
    BuildContext context,
    int index,
    NotificationEntity item,
  ) {
    context.read<NotificationsBloc>().add(
      NotificationsDeleteRequested(item.id),
    );

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.midnightNavy,
        content: Text(
          S.of(context).notificationDeleted,
          style: const TextStyle(color: AppColors.whiteColor),
        ),
        action: SnackBarAction(
          label: S.of(context).notificationsUndo,
          textColor: AppColors.skyBlue,
          onPressed: () {
            context.read<NotificationsBloc>().add(
              NotificationsRestoreRequested(index, item),
            );
          },
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<NotificationsBloc, NotificationsState>(
        buildWhen: (previous, current) =>
            previous.status != current.status ||
            previous.selectedFilterIndex != current.selectedFilterIndex ||
            previous.notificationsEnabled != current.notificationsEnabled ||
            previous.isTogglingStatus != current.isTogglingStatus ||
            !identical(previous.notifications, current.notifications),
        listenWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage ||
            previous.successMessage != current.successMessage,
        listener: (context, state) {
          if (state.errorMessage != null) {
            CustomSnackBar.showError(context, message: state.errorMessage!);
          } else if (state.successMessage != null) {
            CustomSnackBar.showSuccess(context, message: state.successMessage!);
          }
        },
        builder: (context, state) {
          final displayList = state.filteredNotifications;

          return AppScaffold(
            safeTop: true,
            backgroundColor: AppColors.pageBg,
            body: Column(
              children: [
                // ── Header Bar ─────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppPadding.pH12,
                  ),
                  child: Row(
                    children: [
                      const CustomBackButton(),
                      12.szW,
                      Expanded(
                        child: Text(
                          S.of(context).notificationsTitle,
                          overflow: TextOverflow.ellipsis,
                          style: getTextStyle().darkNavy.w700.s20,
                        ),
                      ),

                      // Mark all as read button
                      if (state.unreadCount > 0) ...[
                        InkWell(
                          onTap: () => context.read<NotificationsBloc>().add(
                            const NotificationsMarkAllReadRequested(),
                          ),
                          borderRadius: BorderRadius.circular(8),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 6,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.done_all_rounded,
                                  size: 16,
                                  color: AppColors.steelBlue,
                                ),
                                4.szW,
                                Text(
                                  S.of(context).notificationsMarkAllAsRead,
                                  style: getTextStyle().steelBlue.w600.s12,
                                ),
                              ],
                            ),
                          ),
                        ),
                        6.szW,
                      ],

                      // Delete all button
                      if (state.notifications.isNotEmpty)
                        InkWell(
                          onTap: () => _showDeleteAllConfirmation(context),
                          borderRadius: BorderRadius.circular(8),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 6,
                            ),
                            child: Icon(
                              Icons.delete_outline_rounded,
                              size: 20,
                              color: AppColors.errorRed.withValues(alpha: 0.8),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // ── Filter Chips ────────────────────────────────────────────
                if (state.notifications.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        NotificationFilterChip(
                          index: 0,
                          label: S.of(context).notificationsFilterAll,
                          count: state.notifications.length,
                          isSelected: state.selectedFilterIndex == 0,
                        ),
                        8.szW,
                        NotificationFilterChip(
                          index: 1,
                          label: S.of(context).notificationsFilterUnread,
                          count: state.unreadCount,
                          isSelected: state.selectedFilterIndex == 1,
                        ),
                      ],
                    ),
                  ),

                12.szH,

                // ── Notifications Body ──────────────────────────────────────
                Expanded(child: _buildBody(context, state, displayList)),
              ],
            ),
          );
        },
      );

  Widget _buildBody(
    BuildContext context,
    NotificationsState state,
    List<NotificationEntity> displayList,
  ) {
    if (state.status == NotificationListStatus.loading &&
        state.notifications.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.darkNavy),
      );
    }

    if (state.status == NotificationListStatus.failure &&
        state.notifications.isEmpty) {
      return NetworkErrorWidget(
        onRetry: () => context.read<NotificationsBloc>().loadNotifications(),
      );
    }

    if (displayList.isEmpty) {
      return RefreshIndicator(
        onRefresh: () => context.read<NotificationsBloc>().loadNotifications(),
        color: AppColors.darkNavy,
        backgroundColor: AppColors.whiteColor,
        child: const SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: EdgeInsets.symmetric(vertical: AppPadding.pH16),
          child: NotificationsEmptyCard(),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => context.read<NotificationsBloc>().loadNotifications(),
      color: AppColors.darkNavy,
      backgroundColor: AppColors.whiteColor,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        padding: const EdgeInsets.symmetric(vertical: 6),
        itemCount: displayList.length,
        itemBuilder: (context, index) {
          final item = displayList[index];
          return Dismissible(
            key: ValueKey(
              'notification_${item.id}_${item.createdAt.millisecondsSinceEpoch}',
            ),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: AlignmentDirectional.centerEnd,
              padding: const EdgeInsetsDirectional.only(end: 20),
              decoration: BoxDecoration(
                color: AppColors.errorRed,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.whiteColor,
                    size: 22,
                  ),
                  8.szW,
                  Text(
                    S.of(context).notificationsSwipeDelete,
                    style: getTextStyle().whiteColor.w600.s14,
                  ),
                ],
              ),
            ),
            onDismissed: (_) => _onDeleteNotification(context, index, item),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: NotificationCard(
                notification: item,
                onTap: () => _onNotificationTap(context, item),
              ),
            ),
          );
        },
      ),
    );
  }
}
