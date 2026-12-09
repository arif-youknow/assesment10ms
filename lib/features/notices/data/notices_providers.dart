import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/debug/debug_flags.dart';
import '../../../core/storage/storage_providers.dart';
import '../domain/notices_repository.dart';
import 'mock_notices_adapter.dart';
import 'notices_local_store.dart';
import 'notices_repository_impl.dart';

part 'notices_providers.g.dart';

@Riverpod(keepAlive: true)
Dio noticesDio(Ref ref) {
  final flags = ref.read(debugFlagsProvider.notifier);
  return Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
    ..httpClientAdapter = MockNoticesAdapter(
      consumeLoadFailure: flags.takeLoadFailure,
      consumeSaveFailure: flags.takeSaveFailure,
    );
}

@Riverpod(keepAlive: true)
NoticesRepository noticesRepository(Ref ref) => NoticesRepositoryImpl(
      ref.watch(noticesDioProvider),
      NoticesLocalStore(ref.watch(sharedPreferencesProvider)),
    );
