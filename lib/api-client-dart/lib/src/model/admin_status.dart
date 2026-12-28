//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_status.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminStatus {
  /// Returns a new [AdminStatus] instance.
  AdminStatus({required this.admin});

  @JsonKey(name: r'admin', required: true, includeIfNull: false)
  final bool admin;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is AdminStatus && other.admin == admin;

  @override
  int get hashCode => admin.hashCode;

  factory AdminStatus.fromJson(Map<String, dynamic> json) =>
      _$AdminStatusFromJson(json);

  Map<String, dynamic> toJson() => _$AdminStatusToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
