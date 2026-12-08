import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/logger/app_logger.dart';
import '../../data/repositories/notices_repository_impl.dart';
import '../../domain/models/notice.dart';
import '../../domain/models/notice_filter.dart';
import '../../domain/models/notices_state.dart';
import '../../domain/repositories/notices_repository.dart';

part 'notices_controller.g.dart';

@riverpod
class NoticesController extends _$NoticesController {
  NoticesRepository get _repository => ref.read(noticesRepositoryProvider);

  @override
  NoticesState build() {
    Future.microtask(loadNotices);
    return const NoticesState(isLoading: true);
  }

  Future<void> loadNotices({bool isRefresh = false}) async {
    if (isRefresh && state.isRefreshing) return;

    state = state.copyWith(
      isLoading: !isRefresh && state.notices.isEmpty,
      isRefreshing: isRefresh,
      hasError: false,
    );

    try {
      final notices = await _repository.fetchNotices();
      state = state.copyWith(
        notices: notices,
        isLoading: false,
        isRefreshing: false,
        hasError: false,
        failNextLoadOnce: false,
      );
      AppLogger.success('Loaded ${notices.length} notices');
    } catch (error, stackTrace) {
      AppLogger.error('Failed to load notices', error, stackTrace);
      state = state.copyWith(
        isLoading: false,
        isRefreshing: false,
        hasError: true,
        failNextLoadOnce: false,
      );
    }
  }

  void selectFilter(NoticeFilter filter) {
    if (state.activeFilter == filter) return;
    state = state.copyWith(activeFilter: filter);
  }

  Future<bool> toggleExpandAndMarkRead(Notice notice) async {
    final updatedExpanded = Set<String>.from(state.expandedIds);
    if (updatedExpanded.contains(notice.id)) {
      updatedExpanded.remove(notice.id);
    } else {
      updatedExpanded.add(notice.id);
    }
    state = state.copyWith(expandedIds: updatedExpanded);

    if (!notice.isRead) {
      return markNoticeRead(notice.id);
    }
    return true;
  }

  Future<bool> markNoticeRead(String id) async {
    if (state.inFlightIds.contains(id) || state.isMarkingAllRead) return true;
    final previousNotices = state.notices;
    final target = previousNotices.where((n) => n.id == id).firstOrNull;
    if (target == null || target.isRead) return true;

    state = state.copyWith(
      notices: _replaceReadFlag(previousNotices, id, true),
      inFlightIds: {...state.inFlightIds, id},
    );

    try {
      await _repository.markAsRead(id);
      state = state.copyWith(
        inFlightIds: _withoutId(state.inFlightIds, id),
        failNextSaveOnce: false,
      );
      AppLogger.success('Marked notice $id as read');
      return true;
    } catch (error, stackTrace) {
      AppLogger.error('Rollback markAsRead($id)', error, stackTrace);
      state = state.copyWith(
        notices: _replaceReadFlag(state.notices, id, false),
        inFlightIds: _withoutId(state.inFlightIds, id),
        failNextSaveOnce: false,
      );
      return false;
    }
  }

  Future<bool> markNoticeUnread(String id) async {
    if (state.inFlightIds.contains(id) || state.isMarkingAllRead) return true;
    final target = state.notices.where((n) => n.id == id).firstOrNull;
    if (target == null || !target.isRead) return true;

    state = state.copyWith(
      notices: _replaceReadFlag(state.notices, id, false),
      inFlightIds: {...state.inFlightIds, id},
    );

    try {
      await _repository.markAsUnread(id);
      state = state.copyWith(
        inFlightIds: _withoutId(state.inFlightIds, id),
        failNextSaveOnce: false,
      );
      AppLogger.success('Marked notice $id as unread');
      return true;
    } catch (error, stackTrace) {
      AppLogger.error('Rollback markAsUnread($id)', error, stackTrace);
      state = state.copyWith(
        notices: _replaceReadFlag(state.notices, id, true),
        inFlightIds: _withoutId(state.inFlightIds, id),
        failNextSaveOnce: false,
      );
      return false;
    }
  }

  Future<bool> markAllRead() async {
    if (state.isMarkingAllRead || state.unreadCount == 0) return true;
    final previousNotices = state.notices;
    final updatedNotices = previousNotices
        .map((n) => n.isRead ? n : n.copyWith(isRead: true))
        .toList();

    state = state.copyWith(notices: updatedNotices, isMarkingAllRead: true);

    try {
      final count = await _repository.markAllAsRead();
      state = state.copyWith(isMarkingAllRead: false, failNextSaveOnce: false);
      AppLogger.success('Marked $count notices as read');
      return true;
    } catch (error, stackTrace) {
      AppLogger.error('Rollback markAllRead()', error, stackTrace);
      state = state.copyWith(
        notices: previousNotices,
        isMarkingAllRead: false,
        failNextSaveOnce: false,
      );
      return false;
    }
  }

  void toggleFailNextLoadOnce() {
    final next = !state.failNextLoadOnce;
    _repository.setFailNextLoadOnce(next);
    state = state.copyWith(failNextLoadOnce: next);
  }

  void toggleFailNextSaveOnce() {
    final next = !state.failNextSaveOnce;
    _repository.setFailNextSaveOnce(next);
    state = state.copyWith(failNextSaveOnce: next);
  }

  List<Notice> _replaceReadFlag(List<Notice> list, String id, bool isRead) {
    return list
        .map((n) => n.id == id ? n.copyWith(isRead: isRead) : n)
        .toList();
  }

  Set<String> _withoutId(Set<String> ids, String id) {
    return Set<String>.from(ids)..remove(id);
  }
}
