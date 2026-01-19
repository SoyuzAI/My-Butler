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

abstract class Subscription implements _i1.SerializableModel {
  Subscription._({
    this.id,
    required this.userId,
    required this.name,
    required this.category,
    required this.amount,
    required this.currency,
    required this.billingCycle,
    required this.renewalDate,
    required this.status,
    required this.createdAt,
  });

  factory Subscription({
    int? id,
    required int userId,
    required String name,
    required String category,
    required double amount,
    required String currency,
    required String billingCycle,
    required DateTime renewalDate,
    required String status,
    required DateTime createdAt,
  }) = _SubscriptionImpl;

  factory Subscription.fromJson(Map<String, dynamic> jsonSerialization) {
    return Subscription(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      name: jsonSerialization['name'] as String,
      category: jsonSerialization['category'] as String,
      amount: (jsonSerialization['amount'] as num).toDouble(),
      currency: jsonSerialization['currency'] as String,
      billingCycle: jsonSerialization['billingCycle'] as String,
      renewalDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['renewalDate'],
      ),
      status: jsonSerialization['status'] as String,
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

  String name;

  String category;

  double amount;

  String currency;

  String billingCycle;

  DateTime renewalDate;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [Subscription]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Subscription copyWith({
    int? id,
    int? userId,
    String? name,
    String? category,
    double? amount,
    String? currency,
    String? billingCycle,
    DateTime? renewalDate,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Subscription',
      if (id != null) 'id': id,
      'userId': userId,
      'name': name,
      'category': category,
      'amount': amount,
      'currency': currency,
      'billingCycle': billingCycle,
      'renewalDate': renewalDate.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubscriptionImpl extends Subscription {
  _SubscriptionImpl({
    int? id,
    required int userId,
    required String name,
    required String category,
    required double amount,
    required String currency,
    required String billingCycle,
    required DateTime renewalDate,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         category: category,
         amount: amount,
         currency: currency,
         billingCycle: billingCycle,
         renewalDate: renewalDate,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Subscription]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Subscription copyWith({
    Object? id = _Undefined,
    int? userId,
    String? name,
    String? category,
    double? amount,
    String? currency,
    String? billingCycle,
    DateTime? renewalDate,
    String? status,
    DateTime? createdAt,
  }) {
    return Subscription(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      billingCycle: billingCycle ?? this.billingCycle,
      renewalDate: renewalDate ?? this.renewalDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
