import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/notice.dart';

part 'selected_filter.g.dart';

enum NoticeFilter {
  all,
  unread,
  exams,
  classes,
  general;

  bool matches(Notice n) => switch (this) {
        NoticeFilter.all => true,
        NoticeFilter.unread => !n.isRead,
        NoticeFilter.exams => n.category == NoticeCategory.exams,
        NoticeFilter.classes => n.category == NoticeCategory.classes,
        NoticeFilter.general => n.category == NoticeCategory.general,
      };
}

@riverpod
class SelectedFilter extends _$SelectedFilter {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) => state = filter;
}
