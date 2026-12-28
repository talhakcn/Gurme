// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reported_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ReportedListCWProxy {
  ReportedList id(String id);

  ReportedList title(String title);

  ReportedList authorName(String authorName);

  ReportedList visibility(ReportedListVisibilityEnum visibility);

  ReportedList itemCount(int itemCount);

  ReportedList hidden(bool hidden);

  ReportedList ownerUserId(String ownerUserId);

  ReportedList ownerBlocked(bool ownerBlocked);

  ReportedList openReports(int openReports);

  ReportedList totalReports(int totalReports);

  ReportedList reasons(Map<String, int> reasons);

  ReportedList notes(List<String> notes);

  ReportedList lastReportedAt(DateTime lastReportedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ReportedList(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ReportedList(...).copyWith(id: 12, name: "My name")
  /// ````
  ReportedList call({
    String id,
    String title,
    String authorName,
    ReportedListVisibilityEnum visibility,
    int itemCount,
    bool hidden,
    String ownerUserId,
    bool ownerBlocked,
    int openReports,
    int totalReports,
    Map<String, int> reasons,
    List<String> notes,
    DateTime lastReportedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfReportedList.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfReportedList.copyWith.fieldName(...)`
class _$ReportedListCWProxyImpl implements _$ReportedListCWProxy {
  const _$ReportedListCWProxyImpl(this._value);

  final ReportedList _value;

  @override
  ReportedList id(String id) => this(id: id);

  @override
  ReportedList title(String title) => this(title: title);

  @override
  ReportedList authorName(String authorName) => this(authorName: authorName);

  @override
  ReportedList visibility(ReportedListVisibilityEnum visibility) =>
      this(visibility: visibility);

  @override
  ReportedList itemCount(int itemCount) => this(itemCount: itemCount);

  @override
  ReportedList hidden(bool hidden) => this(hidden: hidden);

  @override
  ReportedList ownerUserId(String ownerUserId) =>
      this(ownerUserId: ownerUserId);

  @override
  ReportedList ownerBlocked(bool ownerBlocked) =>
      this(ownerBlocked: ownerBlocked);

  @override
  ReportedList openReports(int openReports) => this(openReports: openReports);

  @override
  ReportedList totalReports(int totalReports) =>
      this(totalReports: totalReports);

  @override
  ReportedList reasons(Map<String, int> reasons) => this(reasons: reasons);

  @override
  ReportedList notes(List<String> notes) => this(notes: notes);

  @override
  ReportedList lastReportedAt(DateTime lastReportedAt) =>
      this(lastReportedAt: lastReportedAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ReportedList(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ReportedList(...).copyWith(id: 12, name: "My name")
  /// ````
  ReportedList call({
    Object? id = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? authorName = const $CopyWithPlaceholder(),
    Object? visibility = const $CopyWithPlaceholder(),
    Object? itemCount = const $CopyWithPlaceholder(),
    Object? hidden = const $CopyWithPlaceholder(),
    Object? ownerUserId = const $CopyWithPlaceholder(),
    Object? ownerBlocked = const $CopyWithPlaceholder(),
    Object? openReports = const $CopyWithPlaceholder(),
    Object? totalReports = const $CopyWithPlaceholder(),
    Object? reasons = const $CopyWithPlaceholder(),
    Object? notes = const $CopyWithPlaceholder(),
    Object? lastReportedAt = const $CopyWithPlaceholder(),
  }) {
    return ReportedList(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      title: title == const $CopyWithPlaceholder()
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
      authorName: authorName == const $CopyWithPlaceholder()
          ? _value.authorName
          // ignore: cast_nullable_to_non_nullable
          : authorName as String,
      visibility: visibility == const $CopyWithPlaceholder()
          ? _value.visibility
          // ignore: cast_nullable_to_non_nullable
          : visibility as ReportedListVisibilityEnum,
      itemCount: itemCount == const $CopyWithPlaceholder()
          ? _value.itemCount
          // ignore: cast_nullable_to_non_nullable
          : itemCount as int,
      hidden: hidden == const $CopyWithPlaceholder()
          ? _value.hidden
          // ignore: cast_nullable_to_non_nullable
          : hidden as bool,
      ownerUserId: ownerUserId == const $CopyWithPlaceholder()
          ? _value.ownerUserId
          // ignore: cast_nullable_to_non_nullable
          : ownerUserId as String,
      ownerBlocked: ownerBlocked == const $CopyWithPlaceholder()
          ? _value.ownerBlocked
          // ignore: cast_nullable_to_non_nullable
          : ownerBlocked as bool,
      openReports: openReports == const $CopyWithPlaceholder()
          ? _value.openReports
          // ignore: cast_nullable_to_non_nullable
          : openReports as int,
      totalReports: totalReports == const $CopyWithPlaceholder()
          ? _value.totalReports
          // ignore: cast_nullable_to_non_nullable
          : totalReports as int,
      reasons: reasons == const $CopyWithPlaceholder()
          ? _value.reasons
          // ignore: cast_nullable_to_non_nullable
          : reasons as Map<String, int>,
      notes: notes == const $CopyWithPlaceholder()
          ? _value.notes
          // ignore: cast_nullable_to_non_nullable
          : notes as List<String>,
      lastReportedAt: lastReportedAt == const $CopyWithPlaceholder()
          ? _value.lastReportedAt
          // ignore: cast_nullable_to_non_nullable
          : lastReportedAt as DateTime,
    );
  }
}

extension $ReportedListCopyWith on ReportedList {
  /// Returns a callable class that can be used as follows: `instanceOfReportedList.copyWith(...)` or like so:`instanceOfReportedList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ReportedListCWProxy get copyWith => _$ReportedListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportedList _$ReportedListFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ReportedList', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'title',
      'authorName',
      'visibility',
      'itemCount',
      'hidden',
      'ownerUserId',
      'ownerBlocked',
      'openReports',
      'totalReports',
      'reasons',
      'notes',
      'lastReportedAt',
    ],
  );
  final val = ReportedList(
    id: $checkedConvert('id', (v) => v as String),
    title: $checkedConvert('title', (v) => v as String),
    authorName: $checkedConvert('authorName', (v) => v as String),
    visibility: $checkedConvert(
      'visibility',
      (v) => $enumDecode(_$ReportedListVisibilityEnumEnumMap, v),
    ),
    itemCount: $checkedConvert('itemCount', (v) => (v as num).toInt()),
    hidden: $checkedConvert('hidden', (v) => v as bool),
    ownerUserId: $checkedConvert('ownerUserId', (v) => v as String),
    ownerBlocked: $checkedConvert('ownerBlocked', (v) => v as bool),
    openReports: $checkedConvert('openReports', (v) => (v as num).toInt()),
    totalReports: $checkedConvert('totalReports', (v) => (v as num).toInt()),
    reasons: $checkedConvert('reasons', (v) => Map<String, int>.from(v as Map)),
    notes: $checkedConvert(
      'notes',
      (v) => (v as List<dynamic>).map((e) => e as String).toList(),
    ),
    lastReportedAt: $checkedConvert(
      'lastReportedAt',
      (v) => DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$ReportedListToJson(ReportedList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'authorName': instance.authorName,
      'visibility': _$ReportedListVisibilityEnumEnumMap[instance.visibility]!,
      'itemCount': instance.itemCount,
      'hidden': instance.hidden,
      'ownerUserId': instance.ownerUserId,
      'ownerBlocked': instance.ownerBlocked,
      'openReports': instance.openReports,
      'totalReports': instance.totalReports,
      'reasons': instance.reasons,
      'notes': instance.notes,
      'lastReportedAt': instance.lastReportedAt.toIso8601String(),
    };

const _$ReportedListVisibilityEnumEnumMap = {
  ReportedListVisibilityEnum.private: 'private',
  ReportedListVisibilityEnum.unlisted: 'unlisted',
  ReportedListVisibilityEnum.public: 'public',
};
