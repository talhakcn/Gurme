//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_publishing_input.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UserPublishingInput {
  /// Returns a new [UserPublishingInput] instance.
  UserPublishingInput({required this.blocked});

  @JsonKey(name: r'blocked', required: true, includeIfNull: false)
  final bool blocked;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserPublishingInput && other.blocked == blocked;

  @override
  int get hashCode => blocked.hashCode;

  factory UserPublishingInput.fromJson(Map<String, dynamic> json) =>
      _$UserPublishingInputFromJson(json);

  Map<String, dynamic> toJson() => _$UserPublishingInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
