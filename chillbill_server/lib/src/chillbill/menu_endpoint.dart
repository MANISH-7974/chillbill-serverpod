import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'manager.dart';

const _defaults = <(String, String, String, int, int, int)>[
  ('Paneer Tikka', 'Indian', '🧀', 220, 26, 5),
  ('Veg Biryani', 'Indian', '🍛', 250, 24, 5),
  ('Dal Makhani', 'Indian', '🍲', 180, 30, 5),
  ('Butter Chicken', 'Indian', '🍗', 320, 29, 5),
  ('Garlic Naan', 'Indian', '🫓', 50, 27, 8),
  ('Chole Bhature', 'Indian', '🍽️', 160, 28, 5),
  ('Veg Burger', 'Burgers', '🍔', 90, 30, 5),
  ('Chicken Burger', 'Burgers', '🍔', 140, 10, 5),
  ('Cheese Burger', 'Burgers', '🍔', 110, 20, 5),
  ('Spicy Paneer', 'Burgers', '🌶️', 150, 20, 5),
  ('Double Patty', 'Burgers', '🍔', 190, 20, 5),
  ('Mushroom Swiss', 'Burgers', '🍄', 160, 20, 5),
  ('French Fries', 'Sides', '🍟', 60, 30, 8),
  ('Peri Peri Fries', 'Sides', '🍟', 85, 25, 6),
  ('Garlic Bread', 'Sides', '🥖', 120, 25, 6),
  ('Onion Rings', 'Sides', '🧅', 110, 25, 6),
  ('Chicken Nuggets', 'Sides', '🍗', 150, 25, 6),
  ('Loaded Nachos', 'Sides', '🌮', 190, 20, 5),
  ('Cold Coffee', 'Beverages', '🧋', 120, 30, 8),
  ('Oreo Shake', 'Beverages', '🥤', 150, 25, 6),
  ('Masala Chai', 'Beverages', '☕', 40, 40, 10),
  ('Fresh Lime Soda', 'Beverages', '🍋', 70, 30, 8),
  ('Mango Lassi', 'Beverages', '🥭', 90, 25, 6),
  ('Virgin Mojito', 'Beverages', '🍹', 130, 25, 6),
];

class MenuEndpoint extends Endpoint {
  /// Everyone (cashier and manager) reads the menu. The first call fills the empty database.
  Future<List<Dish>> list(Session session) async {
    if (await Dish.db.count(session) == 0) {
      await Dish.db.insert(session, [
        for (final d in _defaults) Dish(name: d.$1, category: d.$2, icon: d.$3, price: d.$4, stock: d.$5, lowAlert: d.$6, active: true),
      ]);
    }
    return Dish.db.find(session, orderBy: (t) => t.name);
  }

  /// Adds a new dish, or updates the dish that has the same name.
  Future<Dish> save(Session session, String pin, Dish dish) async {
    await requireManager(session, pin);
    final name = dish.name.trim();
    if (name.length < 2 || dish.price < 1 || dish.stock < 0 || dish.lowAlert < 0) {
      throw BillException(message: 'Please check the dish details.');
    }
    final existing = await Dish.db.findFirstRow(session, where: (t) => t.name.equals(name));
    final photo = dish.photo != null && dish.photo!.length < 400000 ? dish.photo : null;
    if (existing == null) {
      return Dish.db.insertRow(session, Dish(name: name, category: dish.category, icon: dish.icon, price: dish.price, stock: dish.stock, lowAlert: dish.lowAlert, active: true, photo: photo));
    }
    return Dish.db.updateRow(session, existing.copyWith(category: dish.category, icon: dish.icon, price: dish.price, stock: dish.stock, lowAlert: dish.lowAlert, photo: photo ?? existing.photo));
  }

  /// Hides a dish from the cashier (or brings it back).
  Future<void> setActive(Session session, String pin, int id, bool active) async {
    await requireManager(session, pin);
    final dish = await Dish.db.findById(session, id);
    if (dish != null) await Dish.db.updateRow(session, dish.copyWith(active: active));
  }

  /// Deletes a dish for good. Past bills keep their own copy of the name and price.
  Future<void> remove(Session session, String pin, int id) async {
    await requireManager(session, pin);
    final dish = await Dish.db.findById(session, id);
    if (dish != null) await Dish.db.deleteRow(session, dish);
  }
}
