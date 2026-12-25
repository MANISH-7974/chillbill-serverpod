/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:chillbill_server/src/generated/chillbill/bill.dart'
    as _ic5b8bpr;
import 'package:chillbill_server/src/generated/chillbill/dish.dart'
    as _iy2hipdj;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'chillbill/bill.dart' as _iqs7z9o3;
import 'chillbill/bill_exception.dart' as _inql2jts;
import 'chillbill/bill_item.dart' as _izj316hw;
import 'chillbill/dashboard_stats.dart' as _i0yvaq1a;
import 'chillbill/dish.dart' as _i2meg7gf;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'chillbill/bill.dart';
export 'chillbill/bill_exception.dart';
export 'chillbill/bill_item.dart';
export 'chillbill/dashboard_stats.dart';
export 'chillbill/dish.dart';
export 'greetings/greeting.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iqs7z9o3.Bill>,
          _is.getType<_inql2jts.BillException>,
          _is.getType<_izj316hw.BillItem>,
          _is.getType<_i0yvaq1a.DashboardStats>,
          _is.getType<_i2meg7gf.Dish>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iqs7z9o3.Bill?>,
          _is.getType<_inql2jts.BillException?>,
          _is.getType<_izj316hw.BillItem?>,
          _is.getType<_i0yvaq1a.DashboardStats?>,
          _is.getType<_i2meg7gf.Dish?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<List<_izj316hw.BillItem>>,
          _is.getType<Map<String, double>>,
          _is.getType<Map<String, int>>,
          _is.getType<List<_ic5b8bpr.Bill>>,
          _is.getType<List<_iy2hipdj.Dish>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Bill',
          'BillException',
          'BillItem',
          'DashboardStats',
          'Dish',
          'Greeting',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'bill',
      dartName: 'Bill',
      schema: 'public',
      module: 'chillbill',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'invoice',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'token',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'customer',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'tableRef',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'payment',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'subtotal',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'discount',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'gstPercent',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'tax',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'total',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'items',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:BillItem>',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'dish',
      dartName: 'Dish',
      schema: 'public',
      module: 'chillbill',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'icon',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'price',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'stock',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'lowAlert',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'active',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'photo',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'dish_name_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iqs7z9o3.Bill) {
      return _iqs7z9o3.Bill.fromJson(data) as T;
    }
    if (t == _inql2jts.BillException) {
      return _inql2jts.BillException.fromJson(data) as T;
    }
    if (t == _izj316hw.BillItem) {
      return _izj316hw.BillItem.fromJson(data) as T;
    }
    if (t == _i0yvaq1a.DashboardStats) {
      return _i0yvaq1a.DashboardStats.fromJson(data) as T;
    }
    if (t == _i2meg7gf.Dish) {
      return _i2meg7gf.Dish.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is.getType<_iqs7z9o3.Bill?>()) {
      return (data != null ? _iqs7z9o3.Bill.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inql2jts.BillException?>()) {
      return (data != null ? _inql2jts.BillException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izj316hw.BillItem?>()) {
      return (data != null ? _izj316hw.BillItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0yvaq1a.DashboardStats?>()) {
      return (data != null ? _i0yvaq1a.DashboardStats.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2meg7gf.Dish?>()) {
      return (data != null ? _i2meg7gf.Dish.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_izj316hw.BillItem>) {
      return (data as List)
              .map((e) => deserialize<_izj316hw.BillItem>(e))
              .toList()
          as T;
    }
    if (t == Map<String, double>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<double>(v)),
          )
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_ic5b8bpr.Bill>) {
      return (data as List).map((e) => deserialize<_ic5b8bpr.Bill>(e)).toList()
          as T;
    }
    if (t == List<_iy2hipdj.Dish>) {
      return (data as List).map((e) => deserialize<_iy2hipdj.Dish>(e)).toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iqs7z9o3.Bill => 'Bill',
      _inql2jts.BillException => 'BillException',
      _izj316hw.BillItem => 'BillItem',
      _i0yvaq1a.DashboardStats => 'DashboardStats',
      _i2meg7gf.Dish => 'Dish',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('chillbill.', '');
    }

    switch (data) {
      case _iqs7z9o3.Bill():
        return 'Bill';
      case _inql2jts.BillException():
        return 'BillException';
      case _izj316hw.BillItem():
        return 'BillItem';
      case _i0yvaq1a.DashboardStats():
        return 'DashboardStats';
      case _i2meg7gf.Dish():
        return 'Dish';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Bill') {
      return deserialize<_iqs7z9o3.Bill>(data['data']);
    }
    if (dataClassName == 'BillException') {
      return deserialize<_inql2jts.BillException>(data['data']);
    }
    if (dataClassName == 'BillItem') {
      return deserialize<_izj316hw.BillItem>(data['data']);
    }
    if (dataClassName == 'DashboardStats') {
      return deserialize<_i0yvaq1a.DashboardStats>(data['data']);
    }
    if (dataClassName == 'Dish') {
      return deserialize<_i2meg7gf.Dish>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('chillbill', this);
    _iacs.Protocol().registerHostProtocol('chillbill', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iqs7z9o3.Bill:
        return _iqs7z9o3.Bill.t;
      case _i2meg7gf.Dish:
        return _i2meg7gf.Dish.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'chillbill';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
