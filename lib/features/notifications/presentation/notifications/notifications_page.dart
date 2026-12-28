import 'dart:async';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/core/widgets/feedback/custom_snack_bar.dart';
import 'package:m_kemet/core/widgets/feedback/network_error_widget.dart';
import 'package:m_kemet/core/widgets/layout/internet_restore_listener.dart';
import 'package:m_kemet/core/widgets/sheets/confirm_action_bottom_sheet.dart';
import 'package:m_kemet/features/notifications/domain/entities/notifications/notification_entity.dart';
import 'package:m_kemet/features/notifications/domain/entities/shared/notifications_failure.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/widgets/notification_card.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/widgets/notification_detail_bottom_sheet.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/widgets/notification_filter_chip.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/widgets/notifications_empty_card.dart';
import 'package:m_kemet/features/notifications/presentation/shared/notifications_l10n_mapper.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage>
    with InternetRestoreListener {
  late final NotificationsBloc _bloc;

  @override
  void initState() {
    super.initState();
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
          const NotificationsEvent.deleteAllRequested(),
        );
      },
    );
  }

  void _onNotificationTap(BuildContext context, NotificationEntity item) {
    if (!item.isRead) {
      context.read<NotificationsBloc>().add(
        NotificationsEvent.markReadRequested(item.id),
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
    bloc.add(NotificationsEvent.localRemoved(item.id));

    final messenger = ScaffoldMessenger.of(context)..clearSnackBars();
    final controller = messenger.showSnackBar(
      SnackBar(
        backgroundColor: context.colors.inverseSurface,
        content: Text(
          S.of(context).notificationDeleted,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colors.onInverseSurface,
          ),
        ),
        action: SnackBarAction(
          label: S.of(context).notificationsUndo,
          textColor: context.colors.tertiary,
          onPressed: () {
            bloc.add(NotificationsEvent.restoreRequested(restoreIndex, item));
          },
        ),
        duration: const Duration(seconds: 3),
      ),
    );

    unawaited(
      controller.closed.then((reason) {
        if (reason != SnackBarClosedReason.action) {
          bloc.add(NotificationsEvent.deleteRequested(item.id));
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
    );

    return BlocConsumer<NotificationsBloc, NotificationsState>(
      buildWhen: (previous, current) =>
          previous.status != current.status ||
          previous.selectedFilterIndex != current.selectedFilterIndex ||
          previous.notificationsEnabled != current.notificationsEnabled ||
          previous.isTogglingStatus != current.isTogglingStatus ||
          !listEquals(previous.notifications, current.notifications),
      listenWhen: (previous, current) =>
          previous.failure != current.failure ||
          previous.feedback != current.feedback,
      listener: (context, state) {
        if (state.failure != null &&
            state.failure is! CancelledNotificationsFailure) {
          CustomSnackBar.showError(
            context,
            message: state.failure!.toLocalizedMessage(context),
          );
        } else if (state.feedback != null) {
          CustomSnackBar.showSuccess(
            context,
            message: state.feedback!.toLocalizedMessage(context),
          );
        }
      },
      builder: (context, state) {
        final displayList = state.filteredNotifications;

        return Scaffold(
          backgroundColor: context.colors.surface,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                children: [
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
                        if (state.unreadCount > 0) ...[
                          InkWell(
                            onTap: () => context.read<NotificationsBloc>().add(
                              const NotificationsEvent.markAllReadRequested(),
                            ),
                            borderRadius: BorderRadius.circular(8),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              child: Row(
                                spacing: 4,
                                children: [
                                  Icon(
                                    Icons.done_all_rounded,
                                    size: 16,
                                    color: context.colors.secondary,
                                  ),
                                  Text(
                                    S.of(context).notificationsMarkAllAsRead,
                                    style: context.textTheme.labelMedium
                                        ?.copyWith(
                                          color: context.colors.secondary,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          6.szW,
                        ],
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
                                color: context.colors.error.withValues(
                                  alpha: 0.8,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (state.notifications.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            NotificationFilterChip(
                              index: 0,
                              label: S.of(context).notificationsFilterAll,
                              count: state.notifications.length,
                              isSelected: state.selectedFilterIndex == 0,
                            ),
                            NotificationFilterChip(
                              index: 1,
                              label: S.of(context).notificationsFilterUnread,
                              count: state.unreadCount,
                              isSelected: state.selectedFilterIndex == 1,
                            ),
                          ],
                        ),
                      ),
                    ),
                  12.szH,
                  Expanded(
                    child: _NotificationsBody(
                      state: state,
                      displayList: displayList,
                      onNotificationTap: (item) =>
                          _onNotificationTap(context, item),
                      onDeleteNotification: (index, item) =>
                          _onDeleteNotification(context, index, item),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _NotificationsBody extends StatelessWidget {
  final NotificationsState state;
  final List<NotificationEntity> displayList;
  final ValueChanged<NotificationEntity> onNotificationTap;
  final void Function(int index, NotificationEntity item) onDeleteNotification;

  const _NotificationsBody({
    required this.state,
    required this.displayList,
    required this.onNotificationTap,
    required this.onDeleteNotification,
  });

  @override
  Widget build(BuildContext context) {
    if (state.status == NotificationListStatus.loading &&
        state.notifications.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.primary),
      );
    }

    if (state.status == NotificationListStatus.failure &&
        state.notifications.isEmpty) {
      return NetworkErrorWidget(
        onRetry: () => context.read<NotificationsBloc>().loadNotifications(),
      );
    }

    return RefreshIndicator(
      onRefresh: () => context.read<NotificationsBloc>().loadNotifications(),
      color: context.colors.primary,
      backgroundColor: context.colors.onPrimary,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          if (displayList.isEmpty)
            const SliverPadding(
              padding: EdgeInsets.symmetric(vertical: AppPadding.pH16),
              sliver: SliverToBoxAdapter(child: NotificationsEmptyCard()),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              sliver: SliverList.separated(
                itemCount: displayList.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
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
                        spacing: 8,
                        children: [
                          Icon(
                            Icons.delete_outline_rounded,
                            color: context.colors.onPrimary,
                            size: 22,
                          ),
                          Text(
                            S.of(context).notificationsSwipeDelete,
                            style: context.textTheme.titleSmall?.copyWith(
                              color: context.colors.onPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    onDismissed: (_) => onDeleteNotification(index, item),
                    child: NotificationCard(
                      notification: item,
                      onTap: () => onNotificationTap(item),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
