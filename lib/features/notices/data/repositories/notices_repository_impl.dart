import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/notice.dart';
import '../../domain/repositories/notices_repository.dart';
import '../datasources/mock_notices_adapter.dart';
import '../datasources/notice_local_storage.dart';

part 'notices_repository_impl.g.dart';

@Riverpod(keepAlive: true)
NoticeLocalStorage noticeLocalStorage(Ref ref) => NoticeLocalStorage();

@Riverpod(keepAlive: true)
MockNoticesAdapter mockNoticesAdapter(Ref ref) {
  return MockNoticesAdapter(localStorage: ref.watch(noticeLocalStorageProvider));
}

@Riverpod(keepAlive: true)
Dio noticesDio(Ref ref) {
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice.local'));
  dio.httpClientAdapter = ref.watch(mockNoticesAdapterProvider);
  return dio;
}

@Riverpod(keepAlive: true)
NoticesRepository noticesRepository(Ref ref) {
  return NoticesRepositoryImpl(
    dio: ref.watch(noticesDioProvider),
    adapter: ref.watch(mockNoticesAdapterProvider),
  );
}

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl({
    required Dio dio,
    required MockNoticesAdapter adapter,
  }) : _dio = dio,
       _adapter = adapter;

  final Dio _dio;
  final MockNoticesAdapter _adapter;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    final rawList = response.data?['notices'] as List<dynamic>? ?? [];
    return rawList
        .map((e) => Notice.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  @override
  Future<void> markAsRead(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/read');
  }

  @override
  Future<void> markAsUnread(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
  }

  @override
  Future<int> markAllAsRead() async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    return response.data?['updated'] as int? ?? 0;
  }

  @override
  void setFailNextLoadOnce(bool value) {
    _adapter.failNextLoadOnce = value;
  }

  @override
  void setFailNextSaveOnce(bool value) {
    _adapter.failNextSaveOnce = value;
  }
}
