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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class BillItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BillItem._({
    required this.name,
    required this.qty,
    required this.price,
  });

  factory BillItem({
    required String name,
    required int qty,
    required int price,
  }) = _BillItemImpl;

  factory BillItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return BillItem(
      name: jsonSerialization['name'] as String,
      qty: jsonSerialization['qty'] as int,
      price: jsonSerialization['price'] as int,
    );
  }

  String name;

  int qty;

  int price;

  /// Returns a shallow copy of this [BillItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BillItem copyWith({
    String? name,
    int? qty,
    int? price,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BillItem',
      'name': name,
      'qty': qty,
      'price': price,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BillItem',
      'name': name,
      'qty': qty,
      'price': price,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BillItemImpl extends BillItem {
  _BillItemImpl({
    required String name,
    required int qty,
    required int price,
  }) : super._(
         name: name,
         qty: qty,
         price: price,
       );

  /// Returns a shallow copy of this [BillItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BillItem copyWith({
    String? name,
    int? qty,
    int? price,
  }) {
    return BillItem(
      name: name ?? this.name,
      qty: qty ?? this.qty,
      price: price ?? this.price,
    );
  }
}
