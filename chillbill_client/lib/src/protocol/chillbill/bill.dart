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
import '../chillbill/bill_item.dart' as _iyd14jut;

abstract class Bill
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      items: _izxmu1q3.Protocol().deserialize<List<_iyd14jut.BillItem>>(
        jsonSerialization['items'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Bill]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
