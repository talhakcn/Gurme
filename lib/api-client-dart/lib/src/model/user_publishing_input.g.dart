// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_publishing_input.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UserPublishingInputCWProxy {
  UserPublishingInput blocked(bool blocked);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserPublishingInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserPublishingInput(...).copyWith(id: 12, name: "My name")
  /// ````
  UserPublishingInput call({bool blocked});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfUserPublishingInput.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfUserPublishingInput.copyWith.fieldName(...)`
class _$UserPublishingInputCWProxyImpl implements _$UserPublishingInputCWProxy {
  const _$UserPublishingInputCWProxyImpl(this._value);

  final UserPublishingInput _value;

  @override
  UserPublishingInput blocked(bool blocked) => this(blocked: blocked);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserPublishingInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserPublishingInput(...).copyWith(id: 12, name: "My name")
  /// ````
  UserPublishingInput call({Object? blocked = const $CopyWithPlaceholder()}) {
    return UserPublishingInput(
      blocked: blocked == const $CopyWithPlaceholder()
          ? _value.blocked
          // ignore: cast_nullable_to_non_nullable
          : blocked as bool,
    );
  }
}

extension $UserPublishingInputCopyWith on UserPublishingInput {
  /// Returns a callable class that can be used as follows: `instanceOfUserPublishingInput.copyWith(...)` or like so:`instanceOfUserPublishingInput.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UserPublishingInputCWProxy get copyWith =>
      _$UserPublishingInputCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserPublishingInput _$UserPublishingInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UserPublishingInput', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['blocked']);
      final val = UserPublishingInput(
        blocked: $checkedConvert('blocked', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$UserPublishingInputToJson(
  UserPublishingInput instance,
) => <String, dynamic>{'blocked': instance.blocked};
