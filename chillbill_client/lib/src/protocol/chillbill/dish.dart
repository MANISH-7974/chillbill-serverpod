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

abstract class Dish
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      active: _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
      photo: jsonSerialization['photo'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String category;

  String icon;

  int price;

  int stock;

  int lowAlert;

  bool active;

  String? photo;

  /// Returns a shallow copy of this [Dish]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
