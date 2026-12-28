//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'list_moderation_input.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ListModerationInput {
  /// Returns a new [ListModerationInput] instance.
  ListModerationInput({required this.action});

  @JsonKey(name: r'action', required: true, includeIfNull: false)
  final ListModerationInputActionEnum action;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ListModerationInput && other.action == action;

  @override
  int get hashCode => action.hashCode;

  factory ListModerationInput.fromJson(Map<String, dynamic> json) =>
      _$ListModerationInputFromJson(json);

  Map<String, dynamic> toJson() => _$ListModerationInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}

enum ListModerationInputActionEnum {
  @JsonValue(r'hide')
  hide_(r'hide'),
  @JsonValue(r'restore')
  restore(r'restore'),
  @JsonValue(r'dismiss')
  dismiss(r'dismiss');

  const ListModerationInputActionEnum(this.value);

  final String value;

  @override
  String toString() => value;
}
