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
import 'package:serverpod/serverpod.dart' as _i1;

abstract class AIInteraction
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = AIInteractionTable();

  static const db = AIInteractionRepository._();

  @override
  int? id;

  int userId;

  String prompt;

  String response;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AIInteraction',
      if (id != null) 'id': id,
      'userId': userId,
      'prompt': prompt,
      'response': response,
      'createdAt': createdAt.toJson(),
    };
  }

  static AIInteractionInclude include() {
    return AIInteractionInclude._();
  }

  static AIInteractionIncludeList includeList({
    _i1.WhereExpressionBuilder<AIInteractionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AIInteractionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AIInteractionTable>? orderByList,
    AIInteractionInclude? include,
  }) {
    return AIInteractionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AIInteraction.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AIInteraction.t),
      include: include,
    );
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

class AIInteractionUpdateTable extends _i1.UpdateTable<AIInteractionTable> {
  AIInteractionUpdateTable(super.table);

  _i1.ColumnValue<int, int> userId(int value) => _i1.ColumnValue(
    table.userId,
    value,
  );

  _i1.ColumnValue<String, String> prompt(String value) => _i1.ColumnValue(
    table.prompt,
    value,
  );

  _i1.ColumnValue<String, String> response(String value) => _i1.ColumnValue(
    table.response,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class AIInteractionTable extends _i1.Table<int?> {
  AIInteractionTable({super.tableRelation})
    : super(tableName: 'my_butler_ai_interaction') {
    updateTable = AIInteractionUpdateTable(this);
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
    prompt = _i1.ColumnString(
      'prompt',
      this,
    );
    response = _i1.ColumnString(
      'response',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final AIInteractionUpdateTable updateTable;

  late final _i1.ColumnInt userId;

  late final _i1.ColumnString prompt;

  late final _i1.ColumnString response;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    userId,
    prompt,
    response,
    createdAt,
  ];
}

class AIInteractionInclude extends _i1.IncludeObject {
  AIInteractionInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => AIInteraction.t;
}

class AIInteractionIncludeList extends _i1.IncludeList {
  AIInteractionIncludeList._({
    _i1.WhereExpressionBuilder<AIInteractionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AIInteraction.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => AIInteraction.t;
}

class AIInteractionRepository {
  const AIInteractionRepository._();

  /// Returns a list of [AIInteraction]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<AIInteraction>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AIInteractionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AIInteractionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AIInteractionTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<AIInteraction>(
      where: where?.call(AIInteraction.t),
      orderBy: orderBy?.call(AIInteraction.t),
      orderByList: orderByList?.call(AIInteraction.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [AIInteraction] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<AIInteraction?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AIInteractionTable>? where,
    int? offset,
    _i1.OrderByBuilder<AIInteractionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AIInteractionTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<AIInteraction>(
      where: where?.call(AIInteraction.t),
      orderBy: orderBy?.call(AIInteraction.t),
      orderByList: orderByList?.call(AIInteraction.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [AIInteraction] by its [id] or null if no such row exists.
  Future<AIInteraction?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<AIInteraction>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [AIInteraction]s in the list and returns the inserted rows.
  ///
  /// The returned [AIInteraction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<AIInteraction>> insert(
    _i1.Session session,
    List<AIInteraction> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<AIInteraction>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [AIInteraction] and returns the inserted row.
  ///
  /// The returned [AIInteraction] will have its `id` field set.
  Future<AIInteraction> insertRow(
    _i1.Session session,
    AIInteraction row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AIInteraction>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AIInteraction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AIInteraction>> update(
    _i1.Session session,
    List<AIInteraction> rows, {
    _i1.ColumnSelections<AIInteractionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AIInteraction>(
      rows,
      columns: columns?.call(AIInteraction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AIInteraction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AIInteraction> updateRow(
    _i1.Session session,
    AIInteraction row, {
    _i1.ColumnSelections<AIInteractionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AIInteraction>(
      row,
      columns: columns?.call(AIInteraction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AIInteraction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AIInteraction?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<AIInteractionUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AIInteraction>(
      id,
      columnValues: columnValues(AIInteraction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AIInteraction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AIInteraction>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<AIInteractionUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AIInteractionTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AIInteractionTable>? orderBy,
    _i1.OrderByListBuilder<AIInteractionTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AIInteraction>(
      columnValues: columnValues(AIInteraction.t.updateTable),
      where: where(AIInteraction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AIInteraction.t),
      orderByList: orderByList?.call(AIInteraction.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AIInteraction]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AIInteraction>> delete(
    _i1.Session session,
    List<AIInteraction> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AIInteraction>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AIInteraction].
  Future<AIInteraction> deleteRow(
    _i1.Session session,
    AIInteraction row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AIInteraction>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AIInteraction>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<AIInteractionTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AIInteraction>(
      where: where(AIInteraction.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<AIInteractionTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AIInteraction>(
      where: where?.call(AIInteraction.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
