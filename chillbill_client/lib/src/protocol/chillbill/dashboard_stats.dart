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
import 'package:chillbill_client/src/protocol/protocol.dart' as _izxmu1q3;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class DashboardStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardStats._({
    required this.revenue,
    required this.orders,
    required this.today,
    required this.lowStock,
    required this.outOfStock,
    required this.daily,
    required this.top,
  });

  factory DashboardStats({
    required double revenue,
    required int orders,
    required double today,
    required int lowStock,
    required int outOfStock,
    required Map<String, double> daily,
    required Map<String, int> top,
  }) = _DashboardStatsImpl;

  factory DashboardStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardStats(
      revenue: (jsonSerialization['revenue'] as num).toDouble(),
      orders: jsonSerialization['orders'] as int,
      today: (jsonSerialization['today'] as num).toDouble(),
      lowStock: jsonSerialization['lowStock'] as int,
      outOfStock: jsonSerialization['outOfStock'] as int,
      daily: _izxmu1q3.Protocol().deserialize<Map<String, double>>(
        jsonSerialization['daily'],
      ),
      top: _izxmu1q3.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['top'],
      ),
    );
  }

  double revenue;

  int orders;

  double today;

  int lowStock;

  int outOfStock;

  Map<String, double> daily;

  Map<String, int> top;

  /// Returns a shallow copy of this [DashboardStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardStats copyWith({
    double? revenue,
    int? orders,
    double? today,
    int? lowStock,
    int? outOfStock,
    Map<String, double>? daily,
    Map<String, int>? top,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardStats',
      'revenue': revenue,
      'orders': orders,
      'today': today,
      'lowStock': lowStock,
      'outOfStock': outOfStock,
      'daily': daily.toJson(),
      'top': top.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardStats',
      'revenue': revenue,
      'orders': orders,
      'today': today,
      'lowStock': lowStock,
      'outOfStock': outOfStock,
      'daily': daily.toJson(),
      'top': top.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardStatsImpl extends DashboardStats {
  _DashboardStatsImpl({
    required double revenue,
    required int orders,
    required double today,
    required int lowStock,
    required int outOfStock,
    required Map<String, double> daily,
    required Map<String, int> top,
  }) : super._(
         revenue: revenue,
         orders: orders,
         today: today,
         lowStock: lowStock,
         outOfStock: outOfStock,
         daily: daily,
         top: top,
       );

  /// Returns a shallow copy of this [DashboardStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardStats copyWith({
    double? revenue,
    int? orders,
    double? today,
    int? lowStock,
    int? outOfStock,
    Map<String, double>? daily,
    Map<String, int>? top,
  }) {
    return DashboardStats(
      revenue: revenue ?? this.revenue,
      orders: orders ?? this.orders,
      today: today ?? this.today,
      lowStock: lowStock ?? this.lowStock,
      outOfStock: outOfStock ?? this.outOfStock,
      daily:
          daily ??
          this.daily.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      top:
          top ??
          this.top.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
    );
  }
}
