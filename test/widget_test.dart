import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:notice/features/notices/domain/models/notice.dart';
import 'package:notice/features/notices/domain/models/notice_filter.dart';
import 'package:notice/features/notices/domain/repositories/notices_repository.dart';
import 'package:notice/features/notices/presentation/controllers/notices_controller.dart';

class _FakeNoticesRepository implements NoticesRepository {
  bool failLoad = false;
  bool failSave = false;

  final List<Notice> items = [
    const Notice(
      id: 'n_1',
      category: 'exams',
      titleEn: 'Exam 1',
      titleBn: 'পরীক্ষা ১',
      bodyEn: 'Body 1',
      bodyBn: 'বিবরণ ১',
      publishedAt: '09:00:00',
      isRead: false,
    ),
    const Notice(
      id: 'n_2',
      category: 'classes',
      titleEn: 'Class 1',
      titleBn: 'ক্লাস ১',
      bodyEn: 'Body 2',
      bodyBn: 'বিবরণ ২',
      publishedAt: '10:00:00',
      isRead: true,
    ),
  ];

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    if (failLoad) throw Exception('load failed');
    return unreadOnly
        ? items.where((n) => !n.isRead).toList()
        : List<Notice>.from(items);
  }

  @override
  Future<void> markAsRead(String id) async {
    if (failSave) throw Exception('save failed');
  }

  @override
  Future<void> markAsUnread(String id) async {
    if (failSave) throw Exception('save failed');
  }

  @override
  Future<int> markAllAsRead() async {
    if (failSave) throw Exception('save failed');
    return items.where((n) => !n.isRead).length;
  }

  @override
  void setFailNextLoadOnce(bool value) => failLoad = value;

  @override
  void setFailNextSaveOnce(bool value) => failSave = value;
}

void main() {
  test('loads notices, filters, and rolls back on save failure', () async {
    final repo = _FakeNoticesRepository();
    final container = ProviderContainer(
      overrides: [noticesRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final sub = container.listen(noticesControllerProvider, (_, _) {});
    addTearDown(sub.close);

    await container.read(noticesControllerProvider.notifier).loadNotices();
    var state = container.read(noticesControllerProvider);
    expect(state.notices.length, 2);
    expect(state.unreadCount, 1);

    container
        .read(noticesControllerProvider.notifier)
        .selectFilter(NoticeFilter.unread);
    state = container.read(noticesControllerProvider);
    expect(state.filteredNotices.length, 1);

    // Simulate failed save -> must roll back to unread
    repo.failSave = true;
    final ok = await container
        .read(noticesControllerProvider.notifier)
        .markNoticeRead('n_1');
    expect(ok, isFalse);
    state = container.read(noticesControllerProvider);
    expect(state.unreadCount, 1);

    // Succeed save -> unread becomes 0
    repo.failSave = false;
    final ok2 = await container
        .read(noticesControllerProvider.notifier)
        .markNoticeRead('n_1');
    expect(ok2, isTrue);
    state = container.read(noticesControllerProvider);
    expect(state.unreadCount, 0);
  });
}
