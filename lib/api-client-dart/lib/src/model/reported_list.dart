//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reported_list.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReportedList {
  /// Returns a new [ReportedList] instance.
  ReportedList({
    required this.id,

    required this.title,

    required this.authorName,

    required this.visibility,

    required this.itemCount,

    required this.hidden,

    required this.ownerUserId,

    required this.ownerBlocked,

    required this.openReports,

    required this.totalReports,

    required this.reasons,

    required this.notes,

    required this.lastReportedAt,
  });

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final String id;

  @JsonKey(name: r'title', required: true, includeIfNull: false)
  final String title;

  @JsonKey(name: r'authorName', required: true, includeIfNull: false)
  final String authorName;

  @JsonKey(name: r'visibility', required: true, includeIfNull: false)
  final ReportedListVisibilityEnum visibility;

  @JsonKey(name: r'itemCount', required: true, includeIfNull: false)
  final int itemCount;

  @JsonKey(name: r'hidden', required: true, includeIfNull: false)
  final bool hidden;

  @JsonKey(name: r'ownerUserId', required: true, includeIfNull: false)
  final String ownerUserId;

  @JsonKey(name: r'ownerBlocked', required: true, includeIfNull: false)
  final bool ownerBlocked;

  @JsonKey(name: r'openReports', required: true, includeIfNull: false)
  final int openReports;

  @JsonKey(name: r'totalReports', required: true, includeIfNull: false)
  final int totalReports;

  @JsonKey(name: r'reasons', required: true, includeIfNull: false)
  final Map<String, int> reasons;

  @JsonKey(name: r'notes', required: true, includeIfNull: false)
  final List<String> notes;

  @JsonKey(name: r'lastReportedAt', required: true, includeIfNull: false)
  final DateTime lastReportedAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReportedList &&
          other.id == id &&
          other.title == title &&
          other.authorName == authorName &&
          other.visibility == visibility &&
          other.itemCount == itemCount &&
          other.hidden == hidden &&
          other.ownerUserId == ownerUserId &&
          other.ownerBlocked == ownerBlocked &&
          other.openReports == openReports &&
          other.totalReports == totalReports &&
          other.reasons == reasons &&
          other.notes == notes &&
          other.lastReportedAt == lastReportedAt;

  @override
  int get hashCode =>
      id.hashCode +
      title.hashCode +
      authorName.hashCode +
      visibility.hashCode +
      itemCount.hashCode +
      hidden.hashCode +
      ownerUserId.hashCode +
      ownerBlocked.hashCode +
      openReports.hashCode +
      totalReports.hashCode +
      reasons.hashCode +
      notes.hashCode +
      lastReportedAt.hashCode;

  factory ReportedList.fromJson(Map<String, dynamic> json) =>
      _$ReportedListFromJson(json);

  Map<String, dynamic> toJson() => _$ReportedListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum ReportedListVisibilityEnum {
  @JsonValue(r'private')
  private(r'private'),
  @JsonValue(r'unlisted')
  unlisted(r'unlisted'),
  @JsonValue(r'public')
  public(r'public');

  const ReportedListVisibilityEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
