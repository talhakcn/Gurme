// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_moderation_input.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ListModerationInputCWProxy {
  ListModerationInput action(ListModerationInputActionEnum action);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ListModerationInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ListModerationInput(...).copyWith(id: 12, name: "My name")
  /// ````
  ListModerationInput call({ListModerationInputActionEnum action});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfListModerationInput.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfListModerationInput.copyWith.fieldName(...)`
class _$ListModerationInputCWProxyImpl implements _$ListModerationInputCWProxy {
  const _$ListModerationInputCWProxyImpl(this._value);

  final ListModerationInput _value;

  @override
  ListModerationInput action(ListModerationInputActionEnum action) =>
      this(action: action);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ListModerationInput(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ListModerationInput(...).copyWith(id: 12, name: "My name")
  /// ````
  ListModerationInput call({Object? action = const $CopyWithPlaceholder()}) {
    return ListModerationInput(
      action: action == const $CopyWithPlaceholder()
          ? _value.action
          // ignore: cast_nullable_to_non_nullable
          : action as ListModerationInputActionEnum,
    );
  }
}

extension $ListModerationInputCopyWith on ListModerationInput {
  /// Returns a callable class that can be used as follows: `instanceOfListModerationInput.copyWith(...)` or like so:`instanceOfListModerationInput.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ListModerationInputCWProxy get copyWith =>
      _$ListModerationInputCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListModerationInput _$ListModerationInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ListModerationInput', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['action']);
      final val = ListModerationInput(
        action: $checkedConvert(
          'action',
          (v) => $enumDecode(_$ListModerationInputActionEnumEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ListModerationInputToJson(
  ListModerationInput instance,
) => <String, dynamic>{
  'action': _$ListModerationInputActionEnumEnumMap[instance.action]!,
};

const _$ListModerationInputActionEnumEnumMap = {
  ListModerationInputActionEnum.hide_: 'hide',
  ListModerationInputActionEnum.restore: 'restore',
  ListModerationInputActionEnum.dismiss: 'dismiss',
};
