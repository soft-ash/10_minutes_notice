import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../../core/logger/app_logger.dart';
import 'notice_local_storage.dart';

class MockNoticesAdapter implements HttpClientAdapter {
  MockNoticesAdapter({
    required NoticeLocalStorage localStorage,
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 500),
  }) : _localStorage = localStorage;

  final NoticeLocalStorage _localStorage;
  final Duration loadDelay;
  final Duration saveDelay;

  List<Map<String, dynamic>>? _memoryNotices;
  bool failNextLoadOnce = false;
  bool failNextSaveOnce = false;

  Future<void> _ensureInitialized() async {
    if (_memoryNotices != null) return;
    final rawJson = await rootBundle.loadString('assets/data/notices.json');
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final list = (decoded['notices'] as List<dynamic>)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();

    final savedFlags = await _localStorage.loadReadFlags();
    for (final item in list) {
      final id = item['id'] as String;
      if (savedFlags.containsKey(id)) {
        item['is_read'] = savedFlags[id];
      }
    }
    _memoryNotices = list;
  }

  Future<void> _persistFlags() async {
    if (_memoryNotices == null) return;
    final flags = <String, bool>{
      for (final item in _memoryNotices!)
        item['id'] as String: item['is_read'] as bool,
    };
    await _localStorage.saveReadFlags(flags);
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.path;
    final method = options.method.toUpperCase();
    AppLogger.info('MockAPI $method $path');

    if (method == 'GET' && path == '/notices') {
      await Future<void>.delayed(loadDelay);
      if (failNextLoadOnce) {
        failNextLoadOnce = false;
        return _jsonResponse({'message': 'Simulated network error'}, 503);
      }
      await _ensureInitialized();
      final unreadOnly = options.queryParameters['filter'] == 'unread';
      final result = unreadOnly
          ? _memoryNotices!.where((n) => n['is_read'] == false).toList()
          : List<Map<String, dynamic>>.from(_memoryNotices!);

      return _jsonResponse({
        'server_time': DateTime.now().toIso8601String(),
        'notices': result,
      }, 200);
    }

    if (method == 'POST' && path == '/notices/read-all') {
      await Future<void>.delayed(saveDelay);
      if (failNextSaveOnce) {
        failNextSaveOnce = false;
        return _jsonResponse({'message': 'Simulated save failure'}, 500);
      }
      await _ensureInitialized();
      var updated = 0;
      for (final item in _memoryNotices!) {
        if (item['is_read'] == false) {
          item['is_read'] = true;
          updated++;
        }
      }
      await _persistFlags();
      return _jsonResponse({'updated': updated}, 200);
    }

    final singleReadMatch = RegExp(r'^/notices/([^/]+)/(read|unread)$')
        .firstMatch(path);
    if (method == 'POST' && singleReadMatch != null) {
      await Future<void>.delayed(saveDelay);
      if (failNextSaveOnce) {
        failNextSaveOnce = false;
        return _jsonResponse({'message': 'Simulated save failure'}, 500);
      }
      await _ensureInitialized();
      final id = singleReadMatch.group(1)!;
      final targetRead = singleReadMatch.group(2) == 'read';
      final index = _memoryNotices!.indexWhere((n) => n['id'] == id);
      if (index == -1) {
        return _jsonResponse({'message': 'Notice not found'}, 404);
      }
      _memoryNotices![index]['is_read'] = targetRead;
      await _persistFlags();
      return _jsonResponse({'id': id, 'is_read': targetRead}, 200);
    }

    return _jsonResponse({'message': 'Not found'}, 404);
  }

  ResponseBody _jsonResponse(Map<String, dynamic> body, int statusCode) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
