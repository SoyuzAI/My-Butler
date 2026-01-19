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

abstract class AIInteraction implements _i1.SerializableModel {
  AIInteraction._({
    this.id,
    required this.userId,
    required this.prompt,
    required this.response,
    required this.createdAt,
  });

  factory AIInteraction({
    int? id,
    required int userId,
    required String prompt,
    required String response,
    required DateTime createdAt,
  }) = _AIInteractionImpl;

  factory AIInteraction.fromJson(Map<String, dynamic> jsonSerialization) {
    return AIInteraction(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      prompt: jsonSerialization['prompt'] as String,
      response: jsonSerialization['response'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String prompt;

  String response;

  DateTime createdAt;

  /// Returns a shallow copy of this [AIInteraction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AIInteraction copyWith({
    int? id,
    int? userId,
    String? prompt,
    String? response,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AIInteraction',
      if (id != null) 'id': id,
      'userId': userId,
      'prompt': prompt,
      'response': response,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AIInteractionImpl extends AIInteraction {
  _AIInteractionImpl({
    int? id,
    required int userId,
    required String prompt,
    required String response,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         prompt: prompt,
         response: response,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AIInteraction]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AIInteraction copyWith({
    Object? id = _Undefined,
    int? userId,
    String? prompt,
    String? response,
    DateTime? createdAt,
  }) {
    return AIInteraction(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      prompt: prompt ?? this.prompt,
      response: response ?? this.response,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
