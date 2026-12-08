// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_repository_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticeLocalStorage)
final noticeLocalStorageProvider = NoticeLocalStorageProvider._();

final class NoticeLocalStorageProvider
    extends
        $FunctionalProvider<
          NoticeLocalStorage,
          NoticeLocalStorage,
          NoticeLocalStorage
        >
    with $Provider<NoticeLocalStorage> {
  NoticeLocalStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeLocalStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeLocalStorageHash();

  @$internal
  @override
  $ProviderElement<NoticeLocalStorage> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeLocalStorage create(Ref ref) {
    return noticeLocalStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeLocalStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeLocalStorage>(value),
    );
  }
}

String _$noticeLocalStorageHash() =>
    r'f377b3be404f6d4022b8066a99e2242ead212bcc';

@ProviderFor(mockNoticesAdapter)
final mockNoticesAdapterProvider = MockNoticesAdapterProvider._();

final class MockNoticesAdapterProvider
    extends
        $FunctionalProvider<
          MockNoticesAdapter,
          MockNoticesAdapter,
          MockNoticesAdapter
        >
    with $Provider<MockNoticesAdapter> {
  MockNoticesAdapterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockNoticesAdapterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockNoticesAdapterHash();

  @$internal
  @override
  $ProviderElement<MockNoticesAdapter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MockNoticesAdapter create(Ref ref) {
    return mockNoticesAdapter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockNoticesAdapter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockNoticesAdapter>(value),
    );
  }
}

String _$mockNoticesAdapterHash() =>
    r'38dd8ebfeac7f02eaa4651adf6bf988cf9bedf6e';

@ProviderFor(noticesDio)
final noticesDioProvider = NoticesDioProvider._();

final class NoticesDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  NoticesDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return noticesDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$noticesDioHash() => r'91c7a57915701fe3323414516cfe7f5e40611ab2';

@ProviderFor(noticesRepository)
final noticesRepositoryProvider = NoticesRepositoryProvider._();

final class NoticesRepositoryProvider
    extends
        $FunctionalProvider<
          NoticesRepository,
          NoticesRepository,
          NoticesRepository
        >
    with $Provider<NoticesRepository> {
  NoticesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticesRepository create(Ref ref) {
    return noticesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesRepository>(value),
    );
  }
}

String _$noticesRepositoryHash() => r'32b617a918a207f7d5b23eda77f0fe7faf46b0e5';
