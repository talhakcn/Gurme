//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_bonus_input.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminBonusInput {
  /// Returns a new [AdminBonusInput] instance.
  AdminBonusInput({required this.count});

  // minimum: 1
  // maximum: 20
  @JsonKey(name: r'count', required: true, includeIfNull: false)
  final int count;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AdminBonusInput && other.count == count;

  @override
  int get hashCode => count.hashCode;

  factory AdminBonusInput.fromJson(Map<String, dynamic> json) =>
      _$AdminBonusInputFromJson(json);

  Map<String, dynamic> toJson() => _$AdminBonusInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
