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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class Dish implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Dish._({
    this.id,
    required this.name,
    required this.category,
    required this.icon,
    required this.price,
    required this.stock,
    required this.lowAlert,
    required this.active,
    this.photo,
  });

  factory Dish({
    int? id,
    required String name,
    required String category,
    required String icon,
    required int price,
    required int stock,
    required int lowAlert,
    required bool active,
    String? photo,
  }) = _DishImpl;

  factory Dish.fromJson(Map<String, dynamic> jsonSerialization) {
    return Dish(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      category: jsonSerialization['category'] as String,
      icon: jsonSerialization['icon'] as String,
      price: jsonSerialization['price'] as int,
      stock: jsonSerialization['stock'] as int,
      lowAlert: jsonSerialization['lowAlert'] as int,
      active: _is.BoolJsonExtension.fromJson(jsonSerialization['active']),
      photo: jsonSerialization['photo'] as String?,
    );
  }

  static final t = DishTable();

  static const db = DishRepository._();

  @override
  int? id;

  String name;

  String category;

  String icon;

  int price;

  int stock;

  int lowAlert;

  bool active;

  String? photo;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Dish]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Dish copyWith({
    int? id,
    String? name,
    String? category,
    String? icon,
    int? price,
    int? stock,
    int? lowAlert,
    bool? active,
    String? photo,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Dish',
      if (id != null) 'id': id,
      'name': name,
      'category': category,
      'icon': icon,
      'price': price,
      'stock': stock,
      'lowAlert': lowAlert,
      'active': active,
      if (photo != null) 'photo': photo,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Dish',
      if (id != null) 'id': id,
      'name': name,
      'category': category,
      'icon': icon,
      'price': price,
      'stock': stock,
      'lowAlert': lowAlert,
      'active': active,
      if (photo != null) 'photo': photo,
    };
  }

  static DishInclude include() {
    return DishInclude._();
  }

  static DishIncludeList includeList({
    _is.WhereExpressionBuilder<DishTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DishTable>? orderBy,
    _is.OrderByListBuilder<DishTable>? orderByList,
    DishInclude? include,
  }) {
    return DishIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Dish.t),
      orderByList: orderByList?.call(Dish.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DishImpl extends Dish {
  _DishImpl({
    int? id,
    required String name,
    required String category,
    required String icon,
    required int price,
    required int stock,
    required int lowAlert,
    required bool active,
    String? photo,
  }) : super._(
         id: id,
         name: name,
         category: category,
         icon: icon,
         price: price,
         stock: stock,
         lowAlert: lowAlert,
         active: active,
         photo: photo,
       );

  /// Returns a shallow copy of this [Dish]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Dish copyWith({
    Object? id = _Undefined,
    String? name,
    String? category,
    String? icon,
    int? price,
    int? stock,
    int? lowAlert,
    bool? active,
    Object? photo = _Undefined,
  }) {
    return Dish(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      icon: icon ?? this.icon,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      lowAlert: lowAlert ?? this.lowAlert,
      active: active ?? this.active,
      photo: photo is String? ? photo : this.photo,
    );
  }
}

class DishUpdateTable extends _is.UpdateTable<DishTable> {
  DishUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> icon(String value) => _is.ColumnValue(
    table.icon,
    value,
  );

  _is.ColumnValue<int, int> price(int value) => _is.ColumnValue(
    table.price,
    value,
  );

  _is.ColumnValue<int, int> stock(int value) => _is.ColumnValue(
    table.stock,
    value,
  );

  _is.ColumnValue<int, int> lowAlert(int value) => _is.ColumnValue(
    table.lowAlert,
    value,
  );

  _is.ColumnValue<bool, bool> active(bool value) => _is.ColumnValue(
    table.active,
    value,
  );

  _is.ColumnValue<String, String> photo(String? value) => _is.ColumnValue(
    table.photo,
    value,
  );
}

class DishTable extends _is.Table<int?> {
  DishTable({super.tableRelation}) : super(tableName: 'dish') {
    updateTable = DishUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    icon = _is.ColumnString(
      'icon',
      this,
    );
    price = _is.ColumnInt(
      'price',
      this,
    );
    stock = _is.ColumnInt(
      'stock',
      this,
    );
    lowAlert = _is.ColumnInt(
      'lowAlert',
      this,
    );
    active = _is.ColumnBool(
      'active',
      this,
    );
    photo = _is.ColumnString(
      'photo',
      this,
    );
  }

  late final DishUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString category;

  late final _is.ColumnString icon;

  late final _is.ColumnInt price;

  late final _is.ColumnInt stock;

  late final _is.ColumnInt lowAlert;

  late final _is.ColumnBool active;

  late final _is.ColumnString photo;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    category,
    icon,
    price,
    stock,
    lowAlert,
    active,
    photo,
  ];
}

class DishInclude extends _is.IncludeObject {
  DishInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Dish.t;
}

class DishIncludeList extends _is.IncludeList {
  DishIncludeList._({
    _is.WhereExpressionBuilder<DishTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Dish.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Dish.t;
}

class DishRepository {
  const DishRepository._();

  /// Returns a list of [Dish]s matching the given query parameters.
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
  Future<List<Dish>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DishTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DishTable>? orderBy,
    _is.OrderByListBuilder<DishTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Dish>(
      where: where?.call(Dish.t),
      orderBy: orderBy?.call(Dish.t),
      orderByList: orderByList?.call(Dish.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Dish]s matching the given query parameters every time the
  /// source tables are modified.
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
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Dish.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Dish>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DishTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DishTable>? orderBy,
    _is.OrderByListBuilder<DishTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Dish>(
      where: where?.call(Dish.t),
      orderBy: orderBy?.call(Dish.t),
      orderByList: orderByList?.call(Dish.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Dish] matching the given query parameters.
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
  Future<Dish?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DishTable>? where,
    int? offset,
    _is.OrderByBuilder<DishTable>? orderBy,
    _is.OrderByListBuilder<DishTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Dish>(
      where: where?.call(Dish.t),
      orderBy: orderBy?.call(Dish.t),
      orderByList: orderByList?.call(Dish.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Dish] by its [id] or null if no such row exists.
  Future<Dish?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Dish>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Dish]s in the list and returns the inserted rows.
  ///
  /// The returned [Dish]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Dish>> insert(
    _is.DatabaseSession session,
    List<Dish> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Dish>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Dish] and returns the inserted row.
  ///
  /// The returned [Dish] will have its `id` field set.
  Future<Dish> insertRow(
    _is.DatabaseSession session,
    Dish row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Dish>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Dish]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Dish]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Dish>> upsert(
    _is.DatabaseSession session,
    List<Dish> rows, {
    required _is.ColumnSelections<DishTable> conflictColumns,
    _is.ColumnSelections<DishTable>? updateColumns,
    _is.WhereExpressionBuilder<DishTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Dish>(
      rows,
      conflictColumns: conflictColumns(Dish.t),
      updateColumns: updateColumns?.call(Dish.t),
      updateWhere: updateWhere?.call(Dish.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Dish] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Dish] will have its `id` field set.
  Future<Dish?> upsertRow(
    _is.DatabaseSession session,
    Dish row, {
    required _is.ColumnSelections<DishTable> conflictColumns,
    _is.ColumnSelections<DishTable>? updateColumns,
    _is.WhereExpressionBuilder<DishTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Dish>(
      row,
      conflictColumns: conflictColumns(Dish.t),
      updateColumns: updateColumns?.call(Dish.t),
      updateWhere: updateWhere?.call(Dish.t),
      transaction: transaction,
    );
  }

  /// Updates all [Dish]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Dish>> update(
    _is.DatabaseSession session,
    List<Dish> rows, {
    _is.ColumnSelections<DishTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Dish>(
      rows,
      columns: columns?.call(Dish.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Dish]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Dish> updateRow(
    _is.DatabaseSession session,
    Dish row, {
    _is.ColumnSelections<DishTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Dish>(
      row,
      columns: columns?.call(Dish.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Dish] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Dish?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DishUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Dish>(
      id,
      columnValues: columnValues(Dish.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Dish]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Dish>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DishUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DishTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DishTable>? orderBy,
    _is.OrderByListBuilder<DishTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Dish>(
      columnValues: columnValues(Dish.t.updateTable),
      where: where(Dish.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Dish.t),
      orderByList: orderByList?.call(Dish.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Dish]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Dish>> delete(
    _is.DatabaseSession session,
    List<Dish> rows, {
    _is.OrderByBuilder<DishTable>? orderBy,
    _is.OrderByListBuilder<DishTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Dish>(
      rows,
      orderBy: orderBy?.call(Dish.t),
      orderByList: orderByList?.call(Dish.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Dish].
  Future<Dish> deleteRow(
    _is.DatabaseSession session,
    Dish row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Dish>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Dish>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DishTable> where,
    _is.OrderByBuilder<DishTable>? orderBy,
    _is.OrderByListBuilder<DishTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Dish>(
      where: where(Dish.t),
      orderBy: orderBy?.call(Dish.t),
      orderByList: orderByList?.call(Dish.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DishTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Dish>(
      where: where?.call(Dish.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Dish] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DishTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Dish>(
      where: where(Dish.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
