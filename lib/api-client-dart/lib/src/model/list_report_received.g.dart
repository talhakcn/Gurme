// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_report_received.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ListReportReceivedCWProxy {
  ListReportReceived ok(bool ok);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ListReportReceived(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ListReportReceived(...).copyWith(id: 12, name: "My name")
  /// ````
  ListReportReceived call({bool ok});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfListReportReceived.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfListReportReceived.copyWith.fieldName(...)`
class _$ListReportReceivedCWProxyImpl implements _$ListReportReceivedCWProxy {
  const _$ListReportReceivedCWProxyImpl(this._value);

  final ListReportReceived _value;

  @override
  ListReportReceived ok(bool ok) => this(ok: ok);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ListReportReceived(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ListReportReceived(...).copyWith(id: 12, name: "My name")
  /// ````
  ListReportReceived call({Object? ok = const $CopyWithPlaceholder()}) {
    return ListReportReceived(
      ok: ok == const $CopyWithPlaceholder()
          ? _value.ok
          // ignore: cast_nullable_to_non_nullable
          : ok as bool,
    );
  }
}

extension $ListReportReceivedCopyWith on ListReportReceived {
  /// Returns a callable class that can be used as follows: `instanceOfListReportReceived.copyWith(...)` or like so:`instanceOfListReportReceived.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ListReportReceivedCWProxy get copyWith =>
      _$ListReportReceivedCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListReportReceived _$ListReportReceivedFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ListReportReceived', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['ok']);
      final val = ListReportReceived(
        ok: $checkedConvert('ok', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$ListReportReceivedToJson(ListReportReceived instance) =>
    <String, dynamic>{'ok': instance.ok};
