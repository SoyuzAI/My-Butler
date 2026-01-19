/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class Alert implements _i1.SerializableModel {
  Alert._({
    this.id,
    required this.subscriptionId,
    required this.channel,
    required this.type,
    required this.scheduledAt,
    this.sentAt,
  });

  factory Alert({
    int? id,
    required int subscriptionId,
    required String channel,
    required String type,
    required DateTime scheduledAt,
    DateTime? sentAt,
  }) = _AlertImpl;

  factory Alert.fromJson(Map<String, dynamic> jsonSerialization) {
    return Alert(
      id: jsonSerialization['id'] as int?,
      subscriptionId: jsonSerialization['subscriptionId'] as int,
      channel: jsonSerialization['channel'] as String,
      type: jsonSerialization['type'] as String,
      scheduledAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      sentAt: jsonSerialization['sentAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int subscriptionId;

  String channel;

  String type;

  DateTime scheduledAt;

  DateTime? sentAt;

  /// Returns a shallow copy of this [Alert]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Alert copyWith({
    int? id,
    int? subscriptionId,
    String? channel,
    String? type,
    DateTime? scheduledAt,
    DateTime? sentAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Alert',
      if (id != null) 'id': id,
      'subscriptionId': subscriptionId,
      'channel': channel,
      'type': type,
      'scheduledAt': scheduledAt.toJson(),
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AlertImpl extends Alert {
  _AlertImpl({
    int? id,
    required int subscriptionId,
    required String channel,
    required String type,
    required DateTime scheduledAt,
    DateTime? sentAt,
  }) : super._(
         id: id,
         subscriptionId: subscriptionId,
         channel: channel,
         type: type,
         scheduledAt: scheduledAt,
         sentAt: sentAt,
       );

  /// Returns a shallow copy of this [Alert]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Alert copyWith({
    Object? id = _Undefined,
    int? subscriptionId,
    String? channel,
    String? type,
    DateTime? scheduledAt,
    Object? sentAt = _Undefined,
  }) {
    return Alert(
      id: id is int? ? id : this.id,
      subscriptionId: subscriptionId ?? this.subscriptionId,
      channel: channel ?? this.channel,
      type: type ?? this.type,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      sentAt: sentAt is DateTime? ? sentAt : this.sentAt,
    );
  }
}
