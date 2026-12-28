//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'list_report_received.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ListReportReceived {
  /// Returns a new [ListReportReceived] instance.
  ListReportReceived({required this.ok});

  @JsonKey(name: r'ok', required: true, includeIfNull: false)
  final bool ok;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is ListReportReceived && other.ok == ok;

  @override
  int get hashCode => ok.hashCode;

  factory ListReportReceived.fromJson(Map<String, dynamic> json) =>
      _$ListReportReceivedFromJson(json);

  Map<String, dynamic> toJson() => _$ListReportReceivedToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
