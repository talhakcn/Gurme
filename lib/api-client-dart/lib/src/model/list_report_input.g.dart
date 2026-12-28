// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_report_input.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ListReportInputCWProxy {
  ListReportInput reason(ListReportReason reason);

  ListReportInput note(String? note);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ListReportInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ListReportInput(...).copyWith(id: 12, name: "My name")
  /// ````
  ListReportInput call({ListReportReason reason, String? note});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfListReportInput.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfListReportInput.copyWith.fieldName(...)`
class _$ListReportInputCWProxyImpl implements _$ListReportInputCWProxy {
  const _$ListReportInputCWProxyImpl(this._value);

  final ListReportInput _value;

  @override
  ListReportInput reason(ListReportReason reason) => this(reason: reason);

  @override
  ListReportInput note(String? note) => this(note: note);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ListReportInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ListReportInput(...).copyWith(id: 12, name: "My name")
  /// ````
  ListReportInput call({
    Object? reason = const $CopyWithPlaceholder(),
    Object? note = const $CopyWithPlaceholder(),
  }) {
    return ListReportInput(
      reason: reason == const $CopyWithPlaceholder()
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as ListReportReason,
      note: note == const $CopyWithPlaceholder()
          ? _value.note
          // ignore: cast_nullable_to_non_nullable
          : note as String?,
    );
  }
}

extension $ListReportInputCopyWith on ListReportInput {
  /// Returns a callable class that can be used as follows: `instanceOfListReportInput.copyWith(...)` or like so:`instanceOfListReportInput.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ListReportInputCWProxy get copyWith => _$ListReportInputCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListReportInput _$ListReportInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ListReportInput', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reason']);
      final val = ListReportInput(
        reason: $checkedConvert(
          'reason',
          (v) => $enumDecode(_$ListReportReasonEnumMap, v),
        ),
        note: $checkedConvert('note', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$ListReportInputToJson(ListReportInput instance) =>
    <String, dynamic>{
      'reason': _$ListReportReasonEnumMap[instance.reason]!,
      'note': ?instance.note,
    };

const _$ListReportReasonEnumMap = {
  ListReportReason.spam: 'spam',
  ListReportReason.offensive: 'offensive',
  ListReportReason.misleading: 'misleading',
  ListReportReason.other: 'other',
};
