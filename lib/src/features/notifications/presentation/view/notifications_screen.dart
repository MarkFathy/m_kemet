import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/connectivity/internet_restore_listener.dart';
import 'package:m_kemet/src/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/src/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/src/core/widgets/layout/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/sheets/confirm_action_bottom_sheet.dart';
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
      iconBgColor: context.colors.errorContainer,
      iconColor: context.colors.error,
      title: S.of(context).notificationsDeleteAllTitle,
      message: S.of(context).notificationsDeleteAllMsg,
      cancelLabel: S.of(context).cancel,
      confirmLabel: S.of(context).notificationsDeleteAllConfirm,
      confirmColor: context.colors.error,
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
    final bloc = context.read<NotificationsBloc>();
    final realIndex = bloc.state.notifications.indexWhere(
      (n) => n.id == item.id,
    );
    final restoreIndex = realIndex >= 0 ? realIndex : index;
    bloc.add(NotificationsLocalRemoved(item.id));

    final messenger = ScaffoldMessenger.of(context)..clearSnackBars();
    final controller = messenger.showSnackBar(
      SnackBar(
        backgroundColor: AppColors.midnightNavy,
        content: Text(
          S.of(context).notificationDeleted,
          style: const TextStyle(color: AppColors.whiteColor),
        ),
        action: SnackBarAction(
          label: S.of(context).notificationsUndo,
          textColor: context.colors.tertiary,
          onPressed: () {
            bloc.add(NotificationsRestoreRequested(restoreIndex, item));
          },
        ),
        duration: const Duration(seconds: 3),
      ),
    );

    unawaited(
      controller.closed.then((reason) {
        if (reason != SnackBarClosedReason.action) {
          bloc.add(NotificationsDeleteRequested(item.id));
        }
      }),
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
            backgroundColor: context.colors.surface,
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
                          style: context.textTheme.titleLarge,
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
                                  style: context.textTheme.labelMedium?.copyWith(color: context.colors.secondary),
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
                              color: context.colors.error.withValues(alpha: 0.8),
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
        color: context.colors.primary,
        backgroundColor: context.colors.onPrimary,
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
      color: context.colors.primary,
      backgroundColor: context.colors.onPrimary,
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
                color: context.colors.error,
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
                    style: context.textTheme.titleSmall?.copyWith(color: context.colors.onPrimary),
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
