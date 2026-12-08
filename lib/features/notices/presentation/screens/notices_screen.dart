import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/app_snackbars.dart';
import '../../domain/models/notice.dart';
import '../controllers/notices_controller.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notices_app_bar.dart';
import '../widgets/notices_empty_view.dart';
import '../widgets/notices_error_view.dart';
import '../widgets/notices_skeleton_list.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);

    return Scaffold(
      appBar: NoticesAppBar(
        onMarkAllRead: () => _handleMarkAllRead(context, controller),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!state.isLoading && !state.hasError)
            NoticeFilterBar(
              activeFilter: state.activeFilter,
              unreadCount: state.unreadCount,
              onSelect: controller.selectFilter,
            ),
          Expanded(child: _buildBody(context, ref)),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);

    if (state.isLoading) return const NoticesSkeletonList();
    if (state.hasError && state.notices.isEmpty) {
      return NoticesErrorView(onRetry: controller.loadNotices);
    }

    final items = state.filteredNotices;
    return RefreshIndicator(
      onRefresh: () => controller.loadNotices(isRefresh: true),
      child: items.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.55,
                  child: NoticesEmptyView(activeFilter: state.activeFilter),
                ),
              ],
            )
          : ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: AppSpacing.screenPadding,
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final notice = items[index];
                return NoticeCard(
                  notice: notice,
                  isExpanded: state.expandedIds.contains(notice.id),
                  onTap: () => _handleTapNotice(context, controller, notice),
                  onSwipeToggleRead: () =>
                      _handleSwipeNotice(context, controller, notice),
                  onAttachmentTap: (url) => AppSnackbars.showInfo(
                    context,
                    'attachment_opened'.tr(namedArgs: {'url': url}),
                  ),
                );
              },
            ),
    );
  }

  Future<void> _handleTapNotice(
    BuildContext context,
    NoticesController controller,
    Notice notice,
  ) async {
    final ok = await controller.toggleExpandAndMarkRead(notice);
    if (!ok && context.mounted) {
      AppSnackbars.showAction(
        context,
        message: 'save_failed_single'.tr(),
        actionLabel: 'retry_upper'.tr(),
        onAction: () => _handleRetrySingle(context, controller, notice.id, true),
      );
    }
  }

  Future<void> _handleSwipeNotice(
    BuildContext context,
    NoticesController controller,
    Notice notice,
  ) async {
    final markRead = !notice.isRead;
    final ok = markRead
        ? await controller.markNoticeRead(notice.id)
        : await controller.markNoticeUnread(notice.id);
    if (!context.mounted) return;

    if (!ok) {
      AppSnackbars.showAction(
        context,
        message: markRead
            ? 'save_failed_single'.tr()
            : 'save_failed_unread'.tr(),
        actionLabel: 'retry_upper'.tr(),
        onAction: () =>
            _handleRetrySingle(context, controller, notice.id, markRead),
      );
      return;
    }

    AppSnackbars.showAction(
      context,
      message: markRead ? 'marked_read'.tr() : 'marked_unread'.tr(),
      actionLabel: 'undo_upper'.tr(),
      onAction: () {
        if (markRead) {
          controller.markNoticeUnread(notice.id);
        } else {
          controller.markNoticeRead(notice.id);
        }
      },
    );
  }

  Future<void> _handleRetrySingle(
    BuildContext context,
    NoticesController controller,
    String id,
    bool markRead,
  ) async {
    final ok = markRead
        ? await controller.markNoticeRead(id)
        : await controller.markNoticeUnread(id);
    if (!ok && context.mounted) {
      AppSnackbars.showAction(
        context,
        message: markRead
            ? 'save_failed_single'.tr()
            : 'save_failed_unread'.tr(),
        actionLabel: 'retry_upper'.tr(),
        onAction: () => _handleRetrySingle(context, controller, id, markRead),
      );
    }
  }

  Future<void> _handleMarkAllRead(
    BuildContext context,
    NoticesController controller,
  ) async {
    final ok = await controller.markAllRead();
    if (!ok && context.mounted) {
      AppSnackbars.showAction(
        context,
        message: 'save_failed_all'.tr(),
        actionLabel: 'retry_upper'.tr(),
        onAction: () => _handleMarkAllRead(context, controller),
      );
    }
  }
}
