import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory { classes, exams, general, events, results }

/// Domain entity. Presentation depends on this, never on DTOs or Dio.
@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,

    /// Clock time from the mock API, e.g. "09:45:00".
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
  }) = _Notice;

  const Notice._();

  String title(String languageCode) => languageCode == 'bn' ? titleBn : titleEn;
  String body(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;
}
