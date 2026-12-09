import 'notice.dart';

abstract interface class NoticesRepository {
  /// Throws [NoticesFailure] when the notices cannot be loaded.
  Future<List<Notice>> fetchNotices();

  /// Throws [NoticesFailure] when the save fails.
  Future<void> markRead(String id);

  /// Throws [NoticesFailure] when the save fails.
  Future<void> markAllRead(List<String> ids);
}
