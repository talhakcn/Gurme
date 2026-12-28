//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gurme_client/src/model/list_report_reason.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'list_report_input.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ListReportInput {
  /// Returns a new [ListReportInput] instance.
  ListReportInput({required this.reason, this.note});

  @JsonKey(name: r'reason', required: true, includeIfNull: false)
  final ListReportReason reason;

  @JsonKey(name: r'note', required: false, includeIfNull: false)
  final String? note;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ListReportInput && other.reason == reason && other.note == note;

  @override
  int get hashCode => reason.hashCode + note.hashCode;

  factory ListReportInput.fromJson(Map<String, dynamic> json) =>
      _$ListReportInputFromJson(json);

  Map<String, dynamic> toJson() => _$ListReportInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
