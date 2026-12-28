// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_bonus_input.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminBonusInputCWProxy {
  AdminBonusInput count(int count);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminBonusInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminBonusInput(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminBonusInput call({int count});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminBonusInput.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminBonusInput.copyWith.fieldName(...)`
class _$AdminBonusInputCWProxyImpl implements _$AdminBonusInputCWProxy {
  const _$AdminBonusInputCWProxyImpl(this._value);

  final AdminBonusInput _value;

  @override
  AdminBonusInput count(int count) => this(count: count);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminBonusInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminBonusInput(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminBonusInput call({Object? count = const $CopyWithPlaceholder()}) {
    return AdminBonusInput(
      count: count == const $CopyWithPlaceholder()
          ? _value.count
          // ignore: cast_nullable_to_non_nullable
          : count as int,
    );
  }
}

extension $AdminBonusInputCopyWith on AdminBonusInput {
  /// Returns a callable class that can be used as follows: `instanceOfAdminBonusInput.copyWith(...)` or like so:`instanceOfAdminBonusInput.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminBonusInputCWProxy get copyWith => _$AdminBonusInputCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminBonusInput _$AdminBonusInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminBonusInput', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['count']);
      final val = AdminBonusInput(
        count: $checkedConvert('count', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$AdminBonusInputToJson(AdminBonusInput instance) =>
    <String, dynamic>{'count': instance.count};
