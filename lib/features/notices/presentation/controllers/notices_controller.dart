import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/notices_providers.dart';
import '../../domain/notice.dart';
part 'notices_controller.g.dart';

class FailedSave {
  const FailedSave([this.id]);

  final String? id;
}

@riverpod
class FailedSaveEvents extends _$FailedSaveEvents {
  @override
  FailedSave? build() => null;

  void report(FailedSave failed) {
    state = failed;
  }
}

@riverpod
class NoticesController extends _$NoticesController {
  final Set<String> _pending = {};
  bool _bulkPending = false;

  @override
  Future<List<Notice>> build() {
    return ref.watch(noticesRepositoryProvider).fetchNotices();
  }

  /// Pull to refresh: keeps the previous list available while reloading.
  Future<void> refresh() async {
    ref.invalidateSelf();

    try {
      await future;
    } catch (_) {
      // The error state is shown by the screen.
    }
  }

  /// Retry after a load error.
  void reload() {
    state = const AsyncLoading<List<Notice>>();
    ref.invalidateSelf();
  }

  /// Optimistically marks a notice as read.
  /// Rolls back if persistence fails.
  Future<void> markRead(String id) async {
    final List<Notice>? list = state.value;

    if (list == null || _bulkPending || _pending.contains(id)) {
      return;
    }

    final notice = list.where((n) => n.id == id).firstOrNull;

    if (notice == null || notice.isRead) {
      return;
    }

    _pending.add(id);
    _setRead({id}, true);

    try {
      await ref.read(noticesRepositoryProvider).markRead(id);
    } catch (_) {
      _setRead({id}, false);

      ref
          .read(failedSaveEventsProvider.notifier)
          .report(FailedSave(id));
    } finally {
      _pending.remove(id);
    }
  }

  /// Optimistically marks every unread notice as read.
  Future<void> markAllRead() async {
    final List<Notice>? list = state.value;

    if (list == null || _bulkPending) {
      return;
    }

    final List<String> ids = [
      for (final notice in list)
        if (!notice.isRead) notice.id,
    ];

    if (ids.isEmpty) {
      return;
    }

    final Set<String> idSet = ids.toSet();

    _bulkPending = true;
    _setRead(idSet, true);

    try {
      await ref.read(noticesRepositoryProvider).markAllRead(ids);
    } catch (_) {
      _setRead(idSet, false);

      ref
          .read(failedSaveEventsProvider.notifier)
          .report(const FailedSave());
    } finally {
      _bulkPending = false;
    }
  }

  Future<void> retrySave(FailedSave failed) {
    final id = failed.id;

    if (id == null) {
      return markAllRead();
    }

    return markRead(id);
  }

  void _setRead(Set<String> ids, bool isRead) {
    final List<Notice>? list = state.value;

    if (list == null) {
      return;
    }

    state = AsyncData<List<Notice>>([
      for (final notice in list)
        if (ids.contains(notice.id))
          notice.copyWith(isRead: isRead)
        else
          notice,
    ]);
  }
}
