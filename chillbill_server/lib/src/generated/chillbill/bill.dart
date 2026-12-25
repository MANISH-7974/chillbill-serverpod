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
import 'package:chillbill_server/src/generated/protocol.dart' as _ij9ta2wf;
import 'package:serverpod/serverpod.dart' as _is;
import '../chillbill/bill_item.dart' as _iyd14jut;

abstract class Bill implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Bill._({
    this.id,
    required this.invoice,
    required this.token,
    required this.customer,
    required this.tableRef,
    required this.payment,
    required this.subtotal,
    required this.discount,
    required this.gstPercent,
    required this.tax,
    required this.total,
    required this.status,
    required this.createdAt,
    required this.items,
  });

  factory Bill({
    int? id,
    required String invoice,
    required int token,
    required String customer,
    required String tableRef,
    required String payment,
    required double subtotal,
    required double discount,
    required int gstPercent,
    required double tax,
    required double total,
    required String status,
    required DateTime createdAt,
    required List<_iyd14jut.BillItem> items,
  }) = _BillImpl;

  factory Bill.fromJson(Map<String, dynamic> jsonSerialization) {
    return Bill(
      id: jsonSerialization['id'] as int?,
      invoice: jsonSerialization['invoice'] as String,
      token: jsonSerialization['token'] as int,
      customer: jsonSerialization['customer'] as String,
      tableRef: jsonSerialization['tableRef'] as String,
      payment: jsonSerialization['payment'] as String,
      subtotal: (jsonSerialization['subtotal'] as num).toDouble(),
      discount: (jsonSerialization['discount'] as num).toDouble(),
      gstPercent: jsonSerialization['gstPercent'] as int,
      tax: (jsonSerialization['tax'] as num).toDouble(),
      total: (jsonSerialization['total'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      items: _ij9ta2wf.Protocol().deserialize<List<_iyd14jut.BillItem>>(
        jsonSerialization['items'],
      ),
    );
  }

  static final t = BillTable();

  static const db = BillRepository._();

  @override
  int? id;

  String invoice;

  int token;

  String customer;

  String tableRef;

  String payment;

  double subtotal;

  double discount;

  int gstPercent;

  double tax;

  double total;

  String status;

  DateTime createdAt;

  List<_iyd14jut.BillItem> items;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Bill]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Bill copyWith({
    int? id,
    String? invoice,
    int? token,
    String? customer,
    String? tableRef,
    String? payment,
    double? subtotal,
    double? discount,
    int? gstPercent,
    double? tax,
    double? total,
    String? status,
    DateTime? createdAt,
    List<_iyd14jut.BillItem>? items,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Bill',
      if (id != null) 'id': id,
      'invoice': invoice,
      'token': token,
      'customer': customer,
      'tableRef': tableRef,
      'payment': payment,
      'subtotal': subtotal,
      'discount': discount,
      'gstPercent': gstPercent,
      'tax': tax,
      'total': total,
      'status': status,
      'createdAt': createdAt.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Bill',
      if (id != null) 'id': id,
      'invoice': invoice,
      'token': token,
      'customer': customer,
      'tableRef': tableRef,
      'payment': payment,
      'subtotal': subtotal,
      'discount': discount,
      'gstPercent': gstPercent,
      'tax': tax,
      'total': total,
      'status': status,
      'createdAt': createdAt.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  static BillInclude include() {
    return BillInclude._();
  }

  static BillIncludeList includeList({
    _is.WhereExpressionBuilder<BillTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BillTable>? orderBy,
    _is.OrderByListBuilder<BillTable>? orderByList,
    BillInclude? include,
  }) {
    return BillIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Bill.t),
      orderByList: orderByList?.call(Bill.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BillImpl extends Bill {
  _BillImpl({
    int? id,
    required String invoice,
    required int token,
    required String customer,
    required String tableRef,
    required String payment,
    required double subtotal,
    required double discount,
    required int gstPercent,
    required double tax,
    required double total,
    required String status,
    required DateTime createdAt,
    required List<_iyd14jut.BillItem> items,
  }) : super._(
         id: id,
         invoice: invoice,
         token: token,
         customer: customer,
         tableRef: tableRef,
         payment: payment,
         subtotal: subtotal,
         discount: discount,
         gstPercent: gstPercent,
         tax: tax,
         total: total,
         status: status,
         createdAt: createdAt,
         items: items,
       );

  /// Returns a shallow copy of this [Bill]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Bill copyWith({
    Object? id = _Undefined,
    String? invoice,
    int? token,
    String? customer,
    String? tableRef,
    String? payment,
    double? subtotal,
    double? discount,
    int? gstPercent,
    double? tax,
    double? total,
    String? status,
    DateTime? createdAt,
    List<_iyd14jut.BillItem>? items,
  }) {
    return Bill(
      id: id is int? ? id : this.id,
      invoice: invoice ?? this.invoice,
      token: token ?? this.token,
      customer: customer ?? this.customer,
      tableRef: tableRef ?? this.tableRef,
      payment: payment ?? this.payment,
      subtotal: subtotal ?? this.subtotal,
      discount: discount ?? this.discount,
      gstPercent: gstPercent ?? this.gstPercent,
      tax: tax ?? this.tax,
      total: total ?? this.total,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
    );
  }
}

class BillUpdateTable extends _is.UpdateTable<BillTable> {
  BillUpdateTable(super.table);

  _is.ColumnValue<String, String> invoice(String value) => _is.ColumnValue(
    table.invoice,
    value,
  );

  _is.ColumnValue<int, int> token(int value) => _is.ColumnValue(
    table.token,
    value,
  );

  _is.ColumnValue<String, String> customer(String value) => _is.ColumnValue(
    table.customer,
    value,
  );

  _is.ColumnValue<String, String> tableRef(String value) => _is.ColumnValue(
    table.tableRef,
    value,
  );

  _is.ColumnValue<String, String> payment(String value) => _is.ColumnValue(
    table.payment,
    value,
  );

  _is.ColumnValue<double, double> subtotal(double value) => _is.ColumnValue(
    table.subtotal,
    value,
  );

  _is.ColumnValue<double, double> discount(double value) => _is.ColumnValue(
    table.discount,
    value,
  );

  _is.ColumnValue<int, int> gstPercent(int value) => _is.ColumnValue(
    table.gstPercent,
    value,
  );

  _is.ColumnValue<double, double> tax(double value) => _is.ColumnValue(
    table.tax,
    value,
  );

  _is.ColumnValue<double, double> total(double value) => _is.ColumnValue(
    table.total,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<List<_iyd14jut.BillItem>, List<_iyd14jut.BillItem>> items(
    List<_iyd14jut.BillItem> value,
  ) => _is.ColumnValue(
    table.items,
    value,
  );
}

class BillTable extends _is.Table<int?> {
  BillTable({super.tableRelation}) : super(tableName: 'bill') {
    updateTable = BillUpdateTable(this);
    invoice = _is.ColumnString(
      'invoice',
      this,
    );
    token = _is.ColumnInt(
      'token',
      this,
    );
    customer = _is.ColumnString(
      'customer',
      this,
    );
    tableRef = _is.ColumnString(
      'tableRef',
      this,
    );
    payment = _is.ColumnString(
      'payment',
      this,
    );
    subtotal = _is.ColumnDouble(
      'subtotal',
      this,
    );
    discount = _is.ColumnDouble(
      'discount',
      this,
    );
    gstPercent = _is.ColumnInt(
      'gstPercent',
      this,
    );
    tax = _is.ColumnDouble(
      'tax',
      this,
    );
    total = _is.ColumnDouble(
      'total',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    items = _is.ColumnSerializable<List<_iyd14jut.BillItem>>(
      'items',
      this,
    );
  }

  late final BillUpdateTable updateTable;

  late final _is.ColumnString invoice;

  late final _is.ColumnInt token;

  late final _is.ColumnString customer;

  late final _is.ColumnString tableRef;

  late final _is.ColumnString payment;

  late final _is.ColumnDouble subtotal;

  late final _is.ColumnDouble discount;

  late final _is.ColumnInt gstPercent;

  late final _is.ColumnDouble tax;

  late final _is.ColumnDouble total;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnSerializable<List<_iyd14jut.BillItem>> items;

  @override
  List<_is.Column> get columns => [
    id,
    invoice,
    token,
    customer,
    tableRef,
    payment,
    subtotal,
    discount,
    gstPercent,
    tax,
    total,
    status,
    createdAt,
    items,
  ];
}

class BillInclude extends _is.IncludeObject {
  BillInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Bill.t;
}

class BillIncludeList extends _is.IncludeList {
  BillIncludeList._({
    _is.WhereExpressionBuilder<BillTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Bill.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Bill.t;
}

class BillRepository {
  const BillRepository._();

  /// Returns a list of [Bill]s matching the given query parameters.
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
  Future<List<Bill>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BillTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BillTable>? orderBy,
    _is.OrderByListBuilder<BillTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Bill>(
      where: where?.call(Bill.t),
      orderBy: orderBy?.call(Bill.t),
      orderByList: orderByList?.call(Bill.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Bill]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Bill.t`.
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
  _ida.Stream<List<Bill>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BillTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BillTable>? orderBy,
    _is.OrderByListBuilder<BillTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Bill>(
      where: where?.call(Bill.t),
      orderBy: orderBy?.call(Bill.t),
      orderByList: orderByList?.call(Bill.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Bill] matching the given query parameters.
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
  Future<Bill?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BillTable>? where,
    int? offset,
    _is.OrderByBuilder<BillTable>? orderBy,
    _is.OrderByListBuilder<BillTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Bill>(
      where: where?.call(Bill.t),
      orderBy: orderBy?.call(Bill.t),
      orderByList: orderByList?.call(Bill.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Bill] by its [id] or null if no such row exists.
  Future<Bill?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Bill>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Bill]s in the list and returns the inserted rows.
  ///
  /// The returned [Bill]s will have their `id` fields set.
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
  Future<List<Bill>> insert(
    _is.DatabaseSession session,
    List<Bill> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Bill>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Bill] and returns the inserted row.
  ///
  /// The returned [Bill] will have its `id` field set.
  Future<Bill> insertRow(
    _is.DatabaseSession session,
    Bill row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Bill>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Bill]s in the list and returns the resulting rows.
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
  /// The returned [Bill]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Bill>> upsert(
    _is.DatabaseSession session,
    List<Bill> rows, {
    required _is.ColumnSelections<BillTable> conflictColumns,
    _is.ColumnSelections<BillTable>? updateColumns,
    _is.WhereExpressionBuilder<BillTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Bill>(
      rows,
      conflictColumns: conflictColumns(Bill.t),
      updateColumns: updateColumns?.call(Bill.t),
      updateWhere: updateWhere?.call(Bill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Bill] and returns the resulting row.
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
  /// The returned [Bill] will have its `id` field set.
  Future<Bill?> upsertRow(
    _is.DatabaseSession session,
    Bill row, {
    required _is.ColumnSelections<BillTable> conflictColumns,
    _is.ColumnSelections<BillTable>? updateColumns,
    _is.WhereExpressionBuilder<BillTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Bill>(
      row,
      conflictColumns: conflictColumns(Bill.t),
      updateColumns: updateColumns?.call(Bill.t),
      updateWhere: updateWhere?.call(Bill.t),
      transaction: transaction,
    );
  }

  /// Updates all [Bill]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Bill>> update(
    _is.DatabaseSession session,
    List<Bill> rows, {
    _is.ColumnSelections<BillTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Bill>(
      rows,
      columns: columns?.call(Bill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Bill]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Bill> updateRow(
    _is.DatabaseSession session,
    Bill row, {
    _is.ColumnSelections<BillTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Bill>(
      row,
      columns: columns?.call(Bill.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Bill] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Bill?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BillUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Bill>(
      id,
      columnValues: columnValues(Bill.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Bill]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Bill>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BillUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<BillTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BillTable>? orderBy,
    _is.OrderByListBuilder<BillTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Bill>(
      columnValues: columnValues(Bill.t.updateTable),
      where: where(Bill.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Bill.t),
      orderByList: orderByList?.call(Bill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Bill]s in the list and returns the deleted rows.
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
  Future<List<Bill>> delete(
    _is.DatabaseSession session,
    List<Bill> rows, {
    _is.OrderByBuilder<BillTable>? orderBy,
    _is.OrderByListBuilder<BillTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Bill>(
      rows,
      orderBy: orderBy?.call(Bill.t),
      orderByList: orderByList?.call(Bill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Bill].
  Future<Bill> deleteRow(
    _is.DatabaseSession session,
    Bill row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Bill>(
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
  Future<List<Bill>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BillTable> where,
    _is.OrderByBuilder<BillTable>? orderBy,
    _is.OrderByListBuilder<BillTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Bill>(
      where: where(Bill.t),
      orderBy: orderBy?.call(Bill.t),
      orderByList: orderByList?.call(Bill.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BillTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Bill>(
      where: where?.call(Bill.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Bill] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BillTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Bill>(
      where: where(Bill.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
