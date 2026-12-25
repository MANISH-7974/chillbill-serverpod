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
import 'package:chillbill_client/src/protocol/chillbill/bill.dart' as _it0ynlpn;
import 'package:chillbill_client/src/protocol/chillbill/dish.dart' as _i0wk27qm;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iqs7z9o3.Bill>,
          _isc.getType<_inql2jts.BillException>,
          _isc.getType<_izj316hw.BillItem>,
          _isc.getType<_i0yvaq1a.DashboardStats>,
          _isc.getType<_i2meg7gf.Dish>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iqs7z9o3.Bill?>,
          _isc.getType<_inql2jts.BillException?>,
          _isc.getType<_izj316hw.BillItem?>,
          _isc.getType<_i0yvaq1a.DashboardStats?>,
          _isc.getType<_i2meg7gf.Dish?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<List<_izj316hw.BillItem>>,
          _isc.getType<Map<String, double>>,
          _isc.getType<Map<String, int>>,
          _isc.getType<List<_it0ynlpn.Bill>>,
          _isc.getType<List<_i0wk27qm.Dish>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_iqs7z9o3.Bill?>()) {
      return (data != null ? _iqs7z9o3.Bill.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inql2jts.BillException?>()) {
      return (data != null ? _inql2jts.BillException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izj316hw.BillItem?>()) {
      return (data != null ? _izj316hw.BillItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0yvaq1a.DashboardStats?>()) {
      return (data != null ? _i0yvaq1a.DashboardStats.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2meg7gf.Dish?>()) {
      return (data != null ? _i2meg7gf.Dish.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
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
    if (t == List<_it0ynlpn.Bill>) {
      return (data as List).map((e) => deserialize<_it0ynlpn.Bill>(e)).toList()
          as T;
    }
    if (t == List<_i0wk27qm.Dish>) {
      return (data as List).map((e) => deserialize<_i0wk27qm.Dish>(e)).toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('chillbill', this);
    _iacc.Protocol().registerHostProtocol('chillbill', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
