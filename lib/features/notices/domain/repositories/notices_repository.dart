import '../models/notice.dart';

abstract interface class NoticesRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllAsRead();

  void setFailNextLoadOnce(bool value);

  void setFailNextSaveOnce(bool value);
}
