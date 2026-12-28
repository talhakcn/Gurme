// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_status.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminStatusCWProxy {
  AdminStatus admin(bool admin);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminStatus(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminStatus(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminStatus call({bool admin});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminStatus.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminStatus.copyWith.fieldName(...)`
class _$AdminStatusCWProxyImpl implements _$AdminStatusCWProxy {
  const _$AdminStatusCWProxyImpl(this._value);

  final AdminStatus _value;

  @override
  AdminStatus admin(bool admin) => this(admin: admin);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminStatus(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminStatus(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminStatus call({Object? admin = const $CopyWithPlaceholder()}) {
    return AdminStatus(
      admin: admin == const $CopyWithPlaceholder()
          ? _value.admin
          // ignore: cast_nullable_to_non_nullable
          : admin as bool,
    );
  }
}

extension $AdminStatusCopyWith on AdminStatus {
  /// Returns a callable class that can be used as follows: `instanceOfAdminStatus.copyWith(...)` or like so:`instanceOfAdminStatus.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminStatusCWProxy get copyWith => _$AdminStatusCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminStatus _$AdminStatusFromJson(Map<String, dynamic> json) => $checkedCreate(
  'AdminStatus',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['admin']);
    final val = AdminStatus(admin: $checkedConvert('admin', (v) => v as bool));
    return val;
  },
);

Map<String, dynamic> _$AdminStatusToJson(AdminStatus instance) =>
    <String, dynamic>{'admin': instance.admin};
