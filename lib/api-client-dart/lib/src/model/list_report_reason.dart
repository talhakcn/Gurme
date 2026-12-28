//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

enum ListReportReason {
  @JsonValue(r'spam')
  spam(r'spam'),
  @JsonValue(r'offensive')
  offensive(r'offensive'),
  @JsonValue(r'misleading')
  misleading(r'misleading'),
  @JsonValue(r'other')
  other(r'other');

  const ListReportReason(this.value);

  final String value;

  @override
  String toString() => value;
}
