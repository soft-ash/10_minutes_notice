import 'package:freezed_annotation/freezed_annotation.dart';

import 'notice.dart';
import 'notice_filter.dart';

part 'notices_state.freezed.dart';

@Freezed(makeCollectionsUnmodifiable: false)
abstract class NoticesState with _$NoticesState {
  const NoticesState._();

  const factory NoticesState({
    @Default([]) List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter activeFilter,
    @Default({}) Set<String> expandedIds,
    @Default({}) Set<String> inFlightIds,
    @Default(false) bool isLoading,
    @Default(false) bool isRefreshing,
    @Default(false) bool isMarkingAllRead,
    @Default(false) bool hasError,
    @Default(false) bool failNextLoadOnce,
    @Default(false) bool failNextSaveOnce,
  }) = _NoticesState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  List<Notice> get filteredNotices {
    return switch (activeFilter) {
      NoticeFilter.all => notices,
      NoticeFilter.unread => notices.where((n) => !n.isRead).toList(),
      NoticeFilter.exams =>
        notices.where((n) => n.category == 'exams').toList(),
      NoticeFilter.classes =>
        notices.where((n) => n.category == 'classes').toList(),
      NoticeFilter.general =>
        notices.where((n) => n.category == 'general').toList(),
    };
  }
}
