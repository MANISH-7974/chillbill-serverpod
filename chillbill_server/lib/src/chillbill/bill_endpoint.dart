import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'manager.dart';

class BillEndpoint extends Endpoint {
  /// Creates a bill. The server uses its own prices and stock, so the app cannot cheat.
  Future<Bill> place(Session session, Bill draft) async {
    if (draft.items.isEmpty) throw BillException(message: 'The order is empty.');
    if (![0, 5, 12].contains(draft.gstPercent)) throw BillException(message: 'Invalid GST slab.');
    if (!['Cash', 'UPI', 'Card'].contains(draft.payment)) throw BillException(message: 'Invalid payment type.');
    final discount = draft.discount.clamp(0, 100).toDouble();

    return session.db.transaction((tx) async {
      var subtotal = 0.0;
      final items = <BillItem>[];
      for (final line in draft.items) {
        if (line.qty < 1) throw BillException(message: 'Invalid quantity.');
        final dish = await Dish.db.findFirstRow(session, where: (t) => t.name.equals(line.name) & t.active.equals(true), transaction: tx);
        if (dish == null) throw BillException(message: '${line.name} is not on the menu.');
        if (dish.stock < line.qty) throw BillException(message: 'Only ${dish.stock} ${dish.name} left.');
        await Dish.db.updateRow(session, dish.copyWith(stock: dish.stock - line.qty), transaction: tx);
        subtotal += dish.price * line.qty;
        items.add(BillItem(name: dish.name, qty: line.qty, price: dish.price));
      }
      final off = subtotal * discount / 100;
      final tax = (subtotal - off) * draft.gstPercent / 100;
      final now = DateTime.now().toUtc();
      final ist = istOf(now);
      final dayStart = DateTime.utc(ist.year, ist.month, ist.day).subtract(const Duration(hours: 5, minutes: 30));
      final sameDay = await Bill.db.count(session, where: (t) => t.createdAt >= dayStart, transaction: tx);
      final customer = draft.customer.trim();
      final table = draft.tableRef.trim();
      return Bill.db.insertRow(
        session,
        Bill(
          invoice: 'CB${now.millisecondsSinceEpoch}',
          token: sameDay + 1,
          customer: customer.isEmpty ? 'Guest' : customer,
          tableRef: table.isEmpty ? '-' : table,
          payment: draft.payment,
          subtotal: subtotal,
          discount: off,
          gstPercent: draft.gstPercent,
          tax: tax,
          total: subtotal - off + tax,
          status: 'placed',
          createdAt: now,
          items: items,
        ),
        transaction: tx,
      );
    });
  }

  /// Latest bills first.
  Future<List<Bill>> recent(Session session, int limit) {
    return Bill.db.find(session, orderBy: (t) => t.createdAt.desc(), limit: limit.clamp(1, 200));
  }

  /// Moves a bill through placed, preparing and served.
  Future<Bill?> setStatus(Session session, int id, String status) async {
    if (!['placed', 'preparing', 'served'].contains(status)) throw BillException(message: 'Invalid status.');
    final bill = await Bill.db.findById(session, id);
    if (bill == null) return null;
    return Bill.db.updateRow(session, bill.copyWith(status: status));
  }

  /// Numbers for the manager dashboard.
  Future<DashboardStats> stats(Session session, String pin) async {
    await requireManager(session, pin);
    final bills = await Bill.db.find(session);
    final dishes = await Dish.db.find(session, where: (t) => t.active.equals(true));
    final todayKey = dayKey(DateTime.now().toUtc());
    var revenue = 0.0, today = 0.0;
    final daily = <String, double>{};
    final top = <String, int>{};
    for (final b in bills) {
      revenue += b.total;
      final key = dayKey(b.createdAt);
      daily[key] = (daily[key] ?? 0) + b.total;
      if (key == todayKey) today += b.total;
      for (final i in b.items) {
        top[i.name] = (top[i.name] ?? 0) + i.qty;
      }
    }
    return DashboardStats(
      revenue: revenue,
      orders: bills.length,
      today: today,
      lowStock: dishes.where((d) => d.stock > 0 && d.stock <= d.lowAlert).length,
      outOfStock: dishes.where((d) => d.stock == 0).length,
      daily: daily,
      top: top,
    );
  }
}