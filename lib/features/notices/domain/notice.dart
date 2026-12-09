import 'package:freezed_annotation/freezed_annotation.dart';
part 'notice.freezed.dart';
part 'notice.g.dart';

enum NoticeCategory {
  exams,
  classes,
  general,
}

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    @Default(0) int daysAgo,
    @Default(false) bool isRead,
  }) = _Notice;

  factory Notice.fromJson(Map<String, dynamic> json) =>
      _$NoticeFromJson(json);

  String title(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String body(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;
}
