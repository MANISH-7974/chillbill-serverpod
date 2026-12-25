import 'dart:async';
import 'dart:convert';
import 'package:chillbill_client/chillbill_client.dart' as api;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'client.dart';

const green = Color(0xFF1E6B4D);
const gold = Color(0xFFF1BD61);
// Change these before your presentation.
const adminUser = 'admin';
// Typed by the manager at login. The real PIN lives only on the server.
String adminPass = '';

class Item {
  final String name, category, icon;
  final int price, stock, low;
  final Uint8List? photo;
  bool active = true;
  int? id;
  Item(this.name, this.category, this.icon, this.price, this.stock, [this.low = 5, this.photo]);
  Map<String, dynamic> toJson() => {'n': name, 'c': category, 'i': icon, 'p': price, 's': stock, 'l': low, 'a': active, 'id': id, 'f': photo == null ? null : base64Encode(photo!)};
  static Item fromJson(dynamic j) => Item(j['n'], j['c'], j['i'], j['p'], j['s'], j['l'], j['f'] == null ? null : base64Decode(j['f']))..active = j['a']
    ..id = j['id'];
}

final menu = <Item>[
  Item('Paneer Tikka', 'Indian', '🧀', 220, 26),
  Item('Veg Biryani', 'Indian', '🍛', 250, 24),
  Item('Dal Makhani', 'Indian', '🍲', 180, 30),
  Item('Butter Chicken', 'Indian', '🍗', 320, 29),
  Item('Garlic Naan', 'Indian', '🫓', 50, 27, 8),
  Item('Chole Bhature', 'Indian', '🍽️', 160, 28),
  Item('Veg Burger', 'Burgers', '🍔', 90, 30),
  Item('Chicken Burger', 'Burgers', '🍔', 140, 10),
  Item('Cheese Burger', 'Burgers', '🍔', 110, 20),
  Item('Spicy Paneer', 'Burgers', '🌶️', 150, 20),
  Item('Double Patty', 'Burgers', '🍔', 190, 20),
  Item('Mushroom Swiss', 'Burgers', '🍄', 160, 20),
  Item('French Fries', 'Sides', '🍟', 60, 30, 8),
  Item('Peri Peri Fries', 'Sides', '🍟', 85, 25, 6),
  Item('Garlic Bread', 'Sides', '🥖', 120, 25, 6),
  Item('Onion Rings', 'Sides', '🧅', 110, 25, 6),
  Item('Chicken Nuggets', 'Sides', '🍗', 150, 25, 6),
  Item('Loaded Nachos', 'Sides', '🌮', 190, 20),
  Item('Cold Coffee', 'Beverages', '🧋', 120, 30, 8),
  Item('Oreo Shake', 'Beverages', '🥤', 150, 25, 6),
  Item('Masala Chai', 'Beverages', '☕', 40, 40, 10),
  Item('Fresh Lime Soda', 'Beverages', '🍋', 70, 30, 8),
  Item('Mango Lassi', 'Beverages', '🥭', 90, 25, 6),
  Item('Virgin Mojito', 'Beverages', '🍹', 130, 25, 6),
];

Widget picture(Item i, {double? width, double? height}) {
  Widget fallback() => SizedBox(width: width, height: height, child: Center(child: Text(i.icon, style: const TextStyle(fontSize: 30))));
  if (i.photo != null) return Image.memory(i.photo!, width: width, height: height, fit: BoxFit.cover, gaplessPlayback: true);
  return Image.asset('assets/images/${i.name.toLowerCase().replaceAll(' ', '_')}.jpg', width: width, height: height, fit: BoxFit.cover, errorBuilder: (_, __, ___) => fallback());
}

List<String> categories() => <String>{'Indian', 'Burgers', 'Sides', 'Beverages', ...menu.map((i) => i.category)}.toList();
List<String> liveCategories() => categories().where((c) => menu.any((i) => i.active && i.category == c)).toList();

String rs(num v) => 'Rs ${v.toStringAsFixed(2)}';
Item itemOf(String name) => menu.firstWhere((i) => i.name == name);

final navKey = GlobalKey<NavigatorState>();

void toastGlobal(String m, {bool error = false}) {
  final c = navKey.currentContext;
  if (c != null) toast(c, m, error: error);
}

Map<String, dynamic> billToMap(api.Bill b) {
  final ist = b.createdAt.toUtc().add(const Duration(hours: 5, minutes: 30)).toIso8601String();
  return {
    'id': b.id,
    'invoice': b.invoice,
    'date': ist.substring(0, 10),
    'time': ist.substring(11, 16),
    'token': b.token,
    'customer': b.customer,
    'table': b.tableRef,
    'payment': b.payment,
    'items': [for (final i in b.items) {'name': i.name, 'qty': i.qty, 'price': i.price}],
    'sub': b.subtotal,
    'off': b.discount,
    'gst': b.gstPercent,
    'tax': b.tax,
    'total': b.total,
    'status': b.status,
  };
}

class Store extends ChangeNotifier {
  late SharedPreferences prefs;
  final stock = {for (final i in menu) i.name: i.stock};
  final low = {for (final i in menu) i.name: i.low};
  final cart = <String, int>{};
  final photos = <String, Uint8List>{};
  List<Map<String, dynamic>> orders = [];
  List<Map<String, dynamic>> queue = [];
  bool online = false, _busy = false;

  int get pending => queue.length;

  Future<void> load() async {
    prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('data');
    if (raw == null) return;
    final data = jsonDecode(raw);
    if (data['menu'] != null) {
      final saved = [for (final j in data['menu']) Item.fromJson(j)];
      menu..clear()..addAll(saved);
    }
    stock.addAll(Map<String, int>.from(data['stock'] ?? {}));
    low.addAll(Map<String, int>.from(data['low'] ?? {}));
    orders = [for (final o in data['orders'] ?? []) Map<String, dynamic>.from(o)];
    queue = [for (final o in data['queue'] ?? []) Map<String, dynamic>.from(o)];
    for (final e in Map<String, dynamic>.from(data['photos'] ?? {}).entries) {
      photos[e.key] = base64Decode(e.value);
    }
  }

  Future<void> save() => prefs.setString('data', jsonEncode({'menu': menu, 'stock': stock, 'low': low, 'orders': orders, 'queue': queue, 'photos': {for (final e in photos.entries) e.key: base64Encode(e.value)}}));

  double get subtotal => cart.entries.fold(0.0, (s, e) => s + itemOf(e.key).price * e.value);
  int get count => cart.values.fold(0, (s, q) => s + q);

  void change(String name, int by) {
    final q = ((cart[name] ?? 0) + by).clamp(0, stock[name]!).toInt();
    q == 0 ? cart.remove(name) : cart[name] = q;
    notifyListeners();
  }

  // ---------- Serverpod sync ----------

  void _applyMenu(List<api.Dish> dishes) {
    for (final d in dishes) {
      final p = d.photo;
      if (p != null && p.isNotEmpty) {
        try {
          photos[d.name] = base64Decode(p);
        } catch (_) {}
      }
    }
    menu
      ..clear()
      ..addAll([for (final d in dishes) Item(d.name, d.category, d.icon, d.price, d.stock, d.lowAlert, photos[d.name])..id = d.id..active = d.active]);
    stock
      ..clear()
      ..addAll({for (final d in dishes) d.name: d.stock});
    low
      ..clear()
      ..addAll({for (final d in dishes) d.name: d.lowAlert});
    for (final k in cart.keys.toList()) {
      final s = stock[k];
      if (s == null || s == 0) {
        cart.remove(k);
      } else if (cart[k]! > s) {
        cart[k] = s;
      }
    }
  }

  api.Bill _draft(String customer, String table, String payment, double discount, int gst, List<(String, int, int)> lines) => api.Bill(
        invoice: '',
        token: 0,
        customer: customer,
        tableRef: table,
        payment: payment,
        subtotal: 0,
        discount: discount,
        gstPercent: gst,
        tax: 0,
        total: 0,
        status: 'placed',
        createdAt: DateTime.now().toUtc(),
        items: [for (final l in lines) api.BillItem(name: l.$1, qty: l.$2, price: l.$3)],
      );

  Future<void> _syncPending() async {
    for (final q in List.of(queue)) {
      final draft = _draft(q['customer'], q['table'], q['payment'], (q['discount'] as num).toDouble(), (q['gst'] as num).toInt(), [for (final i in q['items']) (i['name'] as String, (i['qty'] as num).toInt(), (i['price'] as num).toInt())]);
      try {
        await client.bill.place(draft).timeout(const Duration(seconds: 25));
      } on api.BillException catch (e) {
        toastGlobal('An offline order was rejected: ${e.message}', error: true);
      }
      queue.remove(q);
      orders.removeWhere((o) => o['invoice'] == q['invoice']);
    }
  }

  String? lastError;

  Future<void> refresh() async {
    if (_busy) return;
    _busy = true;
    try {
      await _syncPending();
      final dishes = await client.menu.list().timeout(const Duration(seconds: 25));
      final bills = await client.bill.recent(200).timeout(const Duration(seconds: 25));
      _applyMenu(dishes);
      orders = [...orders.where((o) => o['pending'] == true), for (final b in bills) billToMap(b)];
      online = true;
      lastError = null;
      await save();
    } catch (e) {
      online = false;
      final text = e.toString().replaceAll(RegExp(r'\s+'), ' ');
      lastError = text.length > 120 ? '${text.substring(0, 120)}...' : text;
      debugPrint('Sync failed: $e');
    }
    _busy = false;
    notifyListeners();
  }

  Future<Map<String, dynamic>> checkout(String customer, String table, String payment, double discount, int gst) async {
    final lines = [for (final e in cart.entries) (e.key, e.value, itemOf(e.key).price)];
    if (online) {
      try {
        final bill = await client.bill.place(_draft(customer, table, payment, discount, gst, lines)).timeout(const Duration(seconds: 25));
        cart.clear();
        final order = billToMap(bill);
        orders.insert(0, order);
        notifyListeners();
        unawaited(refresh());
        return order;
      } on api.BillException {
        rethrow;
      } catch (_) {
        online = false;
      }
    }
    return _saveOffline(customer, table, payment, discount, gst, lines);
  }

  Future<Map<String, dynamic>> _saveOffline(String customer, String table, String payment, double discount, int gst, List<(String, int, int)> lines) async {
    final now = DateTime.now();
    final today = now.toIso8601String().substring(0, 10);
    final sub = lines.fold(0.0, (s, l) => s + l.$2 * l.$3);
    final off = sub * discount / 100;
    final tax = (sub - off) * gst / 100;
    final c = customer.trim().isEmpty ? 'Guest' : customer.trim();
    final t = table.trim().isEmpty ? '-' : table.trim();
    final items = [for (final l in lines) {'name': l.$1, 'qty': l.$2, 'price': l.$3}];
    final invoice = 'CB${now.millisecondsSinceEpoch}';
    final order = <String, dynamic>{
      'invoice': invoice,
      'date': today,
      'time': now.toIso8601String().substring(11, 16),
      'token': orders.where((o) => o['date'] == today).length + 1,
      'customer': c,
      'table': t,
      'payment': payment,
      'items': items,
      'sub': sub,
      'off': off,
      'gst': gst,
      'tax': tax,
      'total': sub - off + tax,
      'pending': true,
    };
    queue.add({'invoice': invoice, 'customer': c, 'table': t, 'payment': payment, 'discount': discount, 'gst': gst, 'items': items});
    for (final l in lines) {
      stock[l.$1] = stock[l.$1]! - l.$2;
    }
    orders.insert(0, order);
    cart.clear();
    await save();
    notifyListeners();
    return order;
  }

  // ---------- Manager actions (need internet) ----------

  bool _guard() {
    if (online) return true;
    toastGlobal('You are offline. Menu changes need internet.', error: true);
    return false;
  }

  Future<bool> _push(Future<void> Function() op) async {
    var ok = false;
    try {
      await op().timeout(const Duration(seconds: 25));
      ok = true;
    } on api.BillException catch (e) {
      toastGlobal(e.message, error: true);
    } catch (_) {
      online = false;
      toastGlobal('Could not reach the server. The change was not saved.', error: true);
    }
    await refresh();
    return ok;
  }

  Future<void> _saveDish(String name) async {
    final i = itemOf(name);
    await client.menu.save(adminPass, api.Dish(name: i.name, category: i.category, icon: i.icon, price: i.price, stock: stock[name]!, lowAlert: low[name]!, active: i.active, photo: photos[name] == null ? null : base64Encode(photos[name]!)));
  }

  Future<int?> _idOf(Item item) async {
    if (item.id != null) return item.id;
    await refresh();
    return menu.where((m) => m.name == item.name).firstOrNull?.id;
  }

  Future<bool> update(String name, int s, int l) async {
    if (!_guard()) return false;
    stock[name] = s;
    low[name] = l;
    if ((cart[name] ?? 0) > s) s == 0 ? cart.remove(name) : cart[name] = s;
    notifyListeners();
    return _push(() => _saveDish(name));
  }

  Future<bool> restock(String name) => update(name, stock[name]! + 10, low[name]!);

  Future<bool> upsert(Item item) async {
    if (!_guard()) return false;
    if (item.photo != null) photos[item.name] = item.photo!;
    final n = menu.indexWhere((i) => i.name.toLowerCase() == item.name.toLowerCase());
    if (n < 0) {
      menu.add(item);
    } else {
      item.active = menu[n].active;
      item.id = menu[n].id;
      menu[n] = item;
    }
    stock[item.name] = item.stock;
    low[item.name] = item.low;
    notifyListeners();
    return _push(() => _saveDish(item.name));
  }

  Future<bool> setActive(Item item, bool value) async {
    if (!_guard()) return false;
    item.active = value;
    if (!value) cart.remove(item.name);
    notifyListeners();
    return _push(() async {
      final id = await _idOf(item);
      if (id != null) await client.menu.setActive(adminPass, id, value);
    });
  }

  Future<bool> deleteForever(Item item) async {
    if (!_guard()) return false;
    menu.remove(item);
    photos.remove(item.name);
    cart.remove(item.name);
    notifyListeners();
    return _push(() async {
      final id = await _idOf(item);
      if (id != null) await client.menu.remove(adminPass, id);
    });
  }
}

Future<Uint8List> buildReceipt(Map<String, dynamic> o) async {
  final doc = pw.Document();
  pw.Widget row(String a, String b, [bool bold = false]) {
    final style = pw.TextStyle(fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal);
    return pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [pw.Text(a, style: style), pw.Text(b, style: style)]);
  }

  // The built-in PDF font supports only basic Latin characters.
  String safe(Object v) => v.toString().replaceAll(RegExp(r'[^\x20-\x7E]'), '?');
  doc.addPage(pw.Page(
    pageFormat: PdfPageFormat.a5,
    build: (_) => pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.stretch, children: [
      pw.Text('ChillBill', textAlign: pw.TextAlign.center, style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
      pw.SizedBox(height: 10),
      row('Invoice ${o['invoice']}', '${o['date']} ${o['time']}'),
      row('Customer: ${safe(o['customer'])}', 'Table: ${safe(o['table'])}'),
      row('Token ${o['token']}', 'Paid by ${o['payment']}'),
      pw.Divider(),
      for (final i in o['items']) row('${i['qty']} x ${i['name']}', rs(i['qty'] * i['price'])),
      pw.Divider(),
      row('Subtotal', rs(o['sub'])),
      row('Discount', '- ${rs(o['off'])}'),
      row('CGST', rs(o['tax'] / 2)),
      row('SGST', rs(o['tax'] / 2)),
      row('Grand total', rs(o['total']), true),
    ]),
  ));
  return doc.save();
}

Future<void> shareReceipt(Map<String, dynamic> o) async {
  await Printing.sharePdf(bytes: await buildReceipt(o), filename: '${o['invoice']}.pdf');
}

OverlayEntry? currentToast;

void toast(BuildContext c, String msg, {bool error = false}) {
  currentToast?.remove();
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => Popup(msg, error, () {
      if (currentToast == entry) {
        entry.remove();
        currentToast = null;
      }
    }),
  );
  (navKey.currentState?.overlay ?? Overlay.of(c, rootOverlay: true)).insert(entry);
  currentToast = entry;
}

class Popup extends StatefulWidget {
  final String msg;
  final bool error;
  final VoidCallback onDone;
  const Popup(this.msg, this.error, this.onDone, {super.key});
  @override
  State<Popup> createState() => _PopupState();
}

class _PopupState extends State<Popup> with SingleTickerProviderStateMixin {
  late final AnimationController motion = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
  late final CurvedAnimation curve = CurvedAnimation(parent: motion, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);
  Timer? timer;

  @override
  void initState() {
    super.initState();
    motion.forward();
    timer = Timer(const Duration(milliseconds: 2200), () async {
      await motion.reverse();
      if (mounted) widget.onDone();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    curve.dispose();
    motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Positioned(
        right: 16,
        bottom: MediaQuery.paddingOf(context).bottom + MediaQuery.viewInsetsOf(context).bottom + 92,
        child: IgnorePointer(
          child: FadeTransition(
            opacity: curve,
            child: SlideTransition(
              position: Tween(begin: const Offset(1.1, 0), end: Offset.zero).animate(curve),
              child: Material(
                elevation: 10,
                color: const Color(0xFF17231D),
                borderRadius: BorderRadius.circular(14),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width - 32),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(widget.error ? Icons.error_outline : Icons.check_circle_outline, color: widget.error ? const Color(0xFFFF8A7A) : mint, size: 22),
                      const SizedBox(width: 12),
                      Flexible(child: Text(widget.msg, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500))),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}

void open(BuildContext c, Widget page) => Navigator.push(c, MaterialPageRoute(builder: (_) => page));

const cream = Color(0xFFF5F8F3), deep = Color(0xFF17503A), mint = Color(0xFF6EE7A8);
const serif = TextStyle(fontFamily: 'Playfair', fontWeight: FontWeight.bold, fontVariations: [FontVariation('wght', 700)], fontSize: 24);

RoundedRectangleBorder round(double r, [Color? line]) => RoundedRectangleBorder(borderRadius: BorderRadius.circular(r), side: line == null ? BorderSide.none : BorderSide(color: line));

ThemeData appTheme(Brightness b) {
  final dark = b == Brightness.dark;
  final line = dark ? const Color(0xFF2C4438) : const Color(0xFFDCE4DE);
  OutlineInputBorder edge(Color c) => OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: c));
  return ThemeData(
    fontFamily: 'DMSans',
    colorScheme: ColorScheme.fromSeed(seedColor: green, brightness: b, primary: dark ? mint : green, surface: dark ? const Color(0xFF111D17) : Colors.white),
    scaffoldBackgroundColor: dark ? const Color(0xFF0C1610) : cream,
    cardTheme: CardThemeData(color: dark ? const Color(0xFF16241D) : Colors.white, shape: round(18, line)),
    inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: dark ? const Color(0xFF0F1B15) : const Color(0xFFF8FAF8), enabledBorder: edge(line), focusedBorder: edge(dark ? mint : green), border: edge(line)),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(shape: round(12))),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(shape: round(12))),
  );
}

Widget logo(String sub) => Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 40, height: 40, decoration: BoxDecoration(color: gold, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.local_cafe, color: deep)),
      const SizedBox(width: 10),
      Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Text('ChillBill', style: serif.copyWith(fontSize: 20, color: Colors.white)),
        Text(sub, style: const TextStyle(fontSize: 11, color: Color(0xFFC6DDD0))),
      ]),
    ]);

class LineChart extends CustomPainter {
  final List<double> v;
  LineChart(this.v);
  @override
  void paint(Canvas c, Size z) {
    final grid = Paint()..color = Colors.white12;
    for (var k = 0; k < 5; k++) {
      c.drawLine(Offset(0, z.height * k / 4), Offset(z.width, z.height * k / 4), grid);
    }
    if (v.isEmpty) return;
    final top = v.fold(1.0, (a, b) => a > b ? a : b) * 1.15;
    final points = [for (var i = 0; i < v.length; i++) Offset(v.length == 1 ? z.width / 2 : 6 + (z.width - 12) * i / (v.length - 1), z.height * (1 - v[i] / top))];
    final pen = Paint()
      ..color = mint
      ..strokeWidth = 3;
    for (var i = 1; i < points.length; i++) {
      c.drawLine(points[i - 1], points[i], pen);
    }
    for (final p in points) {
      c.drawCircle(p, 5, Paint()..color = gold);
    }
  }

  @override
  bool shouldRepaint(LineChart old) => true;
}

const slices = [Color(0xFF6EE7A8), gold, Color(0xFFE86A5C), Color(0xFF86A8FF), Color(0xFFB58CFF)];

class Donut extends CustomPainter {
  final List<int> v;
  Donut(this.v);
  @override
  void paint(Canvas c, Size z) {
    final total = v.fold(0, (a, b) => a + b);
    var start = -1.5708;
    for (var i = 0; i < v.length; i++) {
      final sweep = 6.28318 * v[i] / total;
      c.drawArc((Offset.zero & z).deflate(16), start, sweep - 0.03, false, Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 30
        ..color = slices[i]);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(Donut old) => true;
}
String asset(String n) => 'assets/images/$n.jpg';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  final store = Store();
  await store.load();
  runApp(MaterialApp(
    navigatorKey: navKey,
    title: 'ChillBill',
    debugShowCheckedModeBanner: false,
    theme: appTheme(Brightness.light),
    builder: (context, child) => MediaQuery.withClampedTextScaling(maxScaleFactor: 1.15, child: child!),
    home: HomePage(store),
  ));
  unawaited(store.refresh());
  Timer.periodic(const Duration(seconds: 20), (_) => store.refresh());
}

class HomePage extends StatefulWidget {
  final Store store;
  const HomePage(this.store, {super.key});
  @override
  State<HomePage> createState() => _HomeState();
}

class _HomeState extends State<HomePage> {
  String category = 'All', query = '';

  Widget card(Item i, double width) {
    final store = widget.store;
    final left = store.stock[i.name]! - (store.cart[i.name] ?? 0);
    return SizedBox(
      width: width,
      child: Card(
        margin: EdgeInsets.zero,
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Stack(children: [
            picture(i, width: width, height: 110),
            Positioned(
              top: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: Text(left == 0 ? 'No more left' : '$left in stock', style: TextStyle(fontSize: 10, color: left <= store.low[i.name]! ? Colors.red : deep)),
              ),
            ),
          ]),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Expanded(child: Text(i.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold))),
                Text('Rs ${i.price}', style: const TextStyle(color: green, fontWeight: FontWeight.bold, fontSize: 12)),
              ]),
              const Text('Freshly prepared', style: TextStyle(fontSize: 11, color: Colors.grey)),
              FilledButton.tonalIcon(onPressed: left == 0
                  ? null
                  : () {
                      store.change(i.name, 1);
                      toast(context, '${i.name} added to order');
                    }, icon: const Icon(Icons.add, size: 16), label: const Text('Add to order', maxLines: 1, overflow: TextOverflow.ellipsis)),
            ]),
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;
    final screen = MediaQuery.sizeOf(context).width;
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => Scaffold(
        appBar: AppBar(backgroundColor: deep, foregroundColor: Colors.white, toolbarHeight: 68, title: logo('Point of sale'), actions: [
          IconButton(
            tooltip: store.online ? 'Online. Tap to sync' : 'Offline. Tap to retry',
            icon: Badge(isLabelVisible: store.pending > 0, label: Text('${store.pending}'), child: Icon(store.online ? Icons.cloud_done : Icons.cloud_off)),
            onPressed: () {
              toast(context, store.online ? 'Syncing with Serverpod Cloud...' : 'Offline: ${store.lastError ?? 'orders are saved and sync later.'}', error: !store.online);
              store.refresh();
            },
          ),
          IconButton(tooltip: 'Manager dashboard', icon: const Icon(Icons.admin_panel_settings), onPressed: () => open(context, LoginPage(store))),
          IconButton(tooltip: 'Help', icon: const Icon(Icons.help_outline), onPressed: () => showAboutDialog(context: context, applicationName: 'ChillBill', applicationVersion: '1.0', children: const [Text('Café billing, GST invoices and stock control. Powered by Serverpod Cloud, and works offline.')])),
        ]),
        endDrawer: Drawer(width: screen < 420 ? screen * 0.9 : 380, child: CartPage(store)),
        body: Column(children: [
          Container(
            color: deep,
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(8),
              child: Row(children: [
                for (final c in ['All', ...liveCategories()])
                  Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(
                      avatar: Icon(const {'All': Icons.grid_view, 'Indian': Icons.local_fire_department, 'Burgers': Icons.lunch_dining, 'Sides': Icons.restaurant, 'Beverages': Icons.local_bar}[c] ?? Icons.fastfood, size: 18, color: category == c ? deep : Colors.white),
                      label: Text(c, style: TextStyle(color: category == c ? deep : Colors.white)),
                      selected: category == c, selectedColor: gold, backgroundColor: const Color(0xFF2A7455), showCheckmark: false, side: BorderSide.none, shape: round(12), onSelected: (_) => setState(() => category = c))),
              ]),
            ),
          ),
          Expanded(
            child: LayoutBuilder(builder: (context, box) {
              final columns = (box.maxWidth / 220).floor().clamp(2, 5).toInt();
              final width = (box.maxWidth - 24 - 10 * (columns - 1)) / columns - 0.1;
              return ListView(padding: const EdgeInsets.all(12), children: [
                Row(children: [
                  const Expanded(child: Text('Good day, let’s serve.', style: serif)),
                  Builder(builder: (c) => FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: const Color(0xFF14291F)), onPressed: () => Scaffold.of(c).openEndDrawer(), icon: const Icon(Icons.menu), label: Text('Order ${store.count}'))),
                ]),
                const SizedBox(height: 12),
                Container(
                  clipBehavior: Clip.antiAlias,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: deep, borderRadius: BorderRadius.circular(18), image: DecorationImage(image: AssetImage(asset('login_bg')), fit: BoxFit.cover, onError: (_, __) {}, colorFilter: const ColorFilter.mode(Color(0xC417503A), BlendMode.srcOver))),
                  child: Row(children: [
                    Expanded(child: Text('Make every order feel special.', style: serif.copyWith(color: Colors.white, fontSize: 22))),
                    const SizedBox(width: 12),
                    Column(children: [
                      Text('${menu.where((i) => i.active).length}', style: serif.copyWith(color: gold, fontSize: 36)),
                      const Text('menu favourites', style: TextStyle(color: Colors.white70, fontSize: 11)),
                    ]),
                  ]),
                ),
                const SizedBox(height: 12),
                TextField(decoration: const InputDecoration(hintText: 'Search menu...', prefixIcon: Icon(Icons.search), fillColor: Colors.white), onChanged: (v) => setState(() => query = v.toLowerCase())),
                for (final c in liveCategories())
                  if ((category == 'All' || !liveCategories().contains(category) || category == c) && menu.any((i) => i.active && i.category == c && i.name.toLowerCase().contains(query))) ...[
                    Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(c, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
                    Wrap(spacing: 10, runSpacing: 10, children: [for (final i in menu.where((i) => i.active && i.category == c && i.name.toLowerCase().contains(query))) card(i, width)]),
                  ],
              ]);
            }),
          ),
        ]),
      ),
    );
  }
}

class CartPage extends StatefulWidget {
  final Store store;
  const CartPage(this.store, {super.key});
  @override
  State<CartPage> createState() => _CartState();
}

class _CartState extends State<CartPage> {
  final customer = TextEditingController(), table = TextEditingController(), discount = TextEditingController();
  String payment = 'Cash';
  int gst = 5;
  bool busy = false;

  double get off => (double.tryParse(discount.text) ?? 0).clamp(0, 100).toDouble();

  @override
  void dispose() {
    customer.dispose();
    table.dispose();
    discount.dispose();
    super.dispose();
  }

  Future<void> pay() async {
    setState(() => busy = true);
    final Map<String, dynamic> order;
    try {
      order = await widget.store.checkout(customer.text, table.text, payment, off, gst);
    } on api.BillException catch (e) {
      if (mounted) {
        setState(() => busy = false);
        toast(context, e.message, error: true);
      }
      return;
    } catch (_) {
      if (mounted) setState(() => busy = false);
      return;
    }
    if (!mounted) return;
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => AlertDialog(
        title: const Text('Order complete'),
        content: Text('Token ${order['token']}\nTotal ${rs(order['total'])}${order['pending'] == true ? '\n\nSaved offline. It will sync when you are online.' : ''}'),
        actions: [
          TextButton(onPressed: () => shareReceipt(order), child: const Text('Share receipt')),
          FilledButton(onPressed: () => Navigator.pop(c), child: const Text('Next order')),
        ],
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  Widget field(TextEditingController c, String label, [TextInputType? type]) => Padding(
        padding: const EdgeInsets.only(top: 10),
        child: TextField(controller: c, keyboardType: type, onChanged: (_) => setState(() {}), decoration: InputDecoration(labelText: label, border: const OutlineInputBorder())),
      );

  @override
  Widget build(BuildContext context) {
    final store = widget.store;
    return Scaffold(
      appBar: AppBar(title: const Text('Current order')),
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final total = store.subtotal * (1 - off / 100) * (1 + gst / 100);
          return ListView(padding: const EdgeInsets.all(16), children: [
            for (final e in store.cart.entries)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(e.key),
                subtitle: Text(rs(itemOf(e.key).price * e.value)),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => store.change(e.key, -1)),
                  Text('${e.value}'),
                  IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: e.value >= store.stock[e.key]! ? null : () => store.change(e.key, 1)),
                ]),
              ),
            field(customer, 'Customer name'),
            field(table, 'Table or order reference'),
            field(discount, 'Discount % (0 to 100)', TextInputType.number),
            const SizedBox(height: 12),
            const Text('Payment'),
            Wrap(spacing: 8, children: [
              for (final p in ['Cash', 'UPI', 'Card']) ChoiceChip(label: Text(p), selected: payment == p, onSelected: (_) => setState(() => payment = p)),
            ]),
            const Text('GST'),
            Wrap(spacing: 8, children: [
              for (final g in [0, 5, 12]) ChoiceChip(label: Text('$g%'), selected: gst == g, onSelected: (_) => setState(() => gst = g)),
            ]),
            const SizedBox(height: 16),
            Text('Grand total: ${rs(total)}', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            FilledButton(onPressed: busy || store.cart.isEmpty ? null : pay, child: const Text('Generate invoice')),
          ]);
        },
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  final Store store;
  const LoginPage(this.store, {super.key});
  @override
  State<LoginPage> createState() => _LoginState();
}

class _LoginState extends State<LoginPage> {
  String user = '', pass = '';

  Future<void> login() async {
    if (user.trim() != adminUser) {
      toast(context, 'Wrong username or password', error: true);
      return;
    }
    try {
      await client.bill.stats(pass).timeout(const Duration(seconds: 25));
      adminPass = pass;
      if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => AdminPage(widget.store)));
    } on api.BillException {
      if (mounted) toast(context, 'Wrong username or password', error: true);
    } catch (_) {
      if (mounted) toast(context, 'Manager login needs internet.', error: true);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Container(
          decoration: BoxDecoration(color: deep, image: DecorationImage(image: AssetImage(asset('login_bg')), fit: BoxFit.cover, onError: (_, __) {}, colorFilter: const ColorFilter.mode(Color(0xCC0D2419), BlendMode.srcOver))),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Card(
                    color: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      Container(color: deep, padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        logo('Admin workspace'),
                        const SizedBox(height: 20),
                        Text('Run a calmer,\nsmarter counter.', style: serif.copyWith(color: Colors.white, fontSize: 30)),
                        const SizedBox(height: 10),
                        const Text('See what’s selling and keep the floor moving with clarity.', style: TextStyle(color: Color(0xFFD3E4DA))),
                        const SizedBox(height: 16),
                        Container(padding: const EdgeInsets.only(left: 12), decoration: const BoxDecoration(border: Border(left: BorderSide(color: gold, width: 2))), child: const Text('“Great hospitality starts with a team that has the right tools.”', style: TextStyle(color: Color(0xFFD6E6DC), fontSize: 12))),
                      ])),
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          const Text('Welcome back.', style: serif),
                          const Padding(padding: EdgeInsets.only(top: 14, bottom: 6), child: Text('Username', style: TextStyle(fontWeight: FontWeight.bold))),
                          TextField(decoration: const InputDecoration(hintText: 'Enter username', prefixIcon: Icon(Icons.person_outline)), onChanged: (v) => user = v),
                          const Padding(padding: EdgeInsets.only(top: 14, bottom: 6), child: Text('Password', style: TextStyle(fontWeight: FontWeight.bold))),
                          TextField(obscureText: true, decoration: const InputDecoration(hintText: 'Enter password', prefixIcon: Icon(Icons.key)), onChanged: (v) => pass = v, onSubmitted: (_) => login()),
                          const SizedBox(height: 16),
                          FilledButton(onPressed: login, child: const Text('Open dashboard')),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: const Color(0xFFFFF8E1), border: Border.all(color: gold), borderRadius: BorderRadius.circular(8)),
                            child: const Text('Demo login for judges\nUsername: admin\nPassword: demo2026', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w600, height: 1.5)),
                          ),
                          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Return to POS terminal')),
                        ]),
                      ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}

class AdminPage extends StatefulWidget {
  final Store store;
  const AdminPage(this.store, {super.key});
  @override
  State<AdminPage> createState() => _AdminState();
}

class _AdminState extends State<AdminPage> {
  DateTime? from, to;
  bool monthly = false;
  int tab = 0;
  String filter = 'All', dish = '', search = '';

  String day(DateTime d) => d.toIso8601String().substring(0, 10);
  double sum(Iterable<Map<String, dynamic>> list) => list.fold(0.0, (s, o) => s + (o['total'] as num));

  Future<void> pick(bool start) async {
    final d = await showDatePicker(context: context, initialDate: (start ? from : to) ?? DateTime.now(), firstDate: DateTime(2025), lastDate: DateTime(2035));
    if (d != null && mounted) setState(() => start ? from = d : to = d);
  }

  Future<void> edit(Item i) async {
    var s = '${widget.store.stock[i.name]}', l = '${widget.store.low[i.name]}';
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(i.name),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextFormField(initialValue: s, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Current stock'), onChanged: (v) => s = v),
          const SizedBox(height: 18),
          TextFormField(initialValue: l, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Alert at or below'), onChanged: (v) => l = v),
        ]),
        actions: [FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Save'))],
      ),
    );
    if (ok != true || !mounted) return;
    final a = int.tryParse(s), b = int.tryParse(l);
    if (a == null || b == null || a < 0 || b < 0) {
      toast(context, 'Enter whole numbers, 0 or more', error: true);
    } else {
      final saved = await widget.store.update(i.name, a, b);
      if (saved && mounted) toast(context, 'Saved stock for ${i.name}');
    }
  }

  void preview(Map<String, dynamic> o) => open(
        context,
        Scaffold(
          appBar: AppBar(title: const Text('Invoice preview', style: serif)),
          body: PdfPreview(build: (_) => buildReceipt(o), allowPrinting: false, allowSharing: false, canChangePageFormat: false, canChangeOrientation: false, canDebug: false),
        ),
      );

  Future<void> copyCsv(List<Map<String, dynamic>> list) async {
    String q(Object v) {
      var s = v.toString();
      if (s.startsWith(RegExp(r'[=+\-@]'))) s = "'$s";
      return '"${s.replaceAll('"', '""')}"';
    }

    final rows = [
      'Invoice,Date,Time,Token,Table,Customer,Items,Total,Payment',
      for (final o in list)
        [o['invoice'], o['date'], o['time'], o['token'], o['table'], o['customer'], (o['items'] as List).map((i) => '${i['qty']}x ${i['name']}').join('; '), o['total'], o['payment']].map((v) => q(v)).join(','),
    ];
    await Clipboard.setData(ClipboardData(text: rows.join('\n')));
    if (mounted) toast(context, 'Sales CSV copied');
  }

  Widget panel(String title, List<Widget> children) => Card(
        child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [Text(title, style: serif.copyWith(fontSize: 18)), const SizedBox(height: 8), ...children])),
      );

  Widget bar(String label, num value, num max, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label), Text(text)]),
          LinearProgressIndicator(value: max == 0 ? 0 : value / max, minHeight: 8, color: mint),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final store = widget.store;
    return Theme(
      data: appTheme(Brightness.dark),
      child: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final list = store.orders.where((o) => (from == null || o['date'].compareTo(day(from!)) >= 0) && (to == null || o['date'].compareTo(day(to!)) <= 0)).toList();
          final today = store.orders.where((o) => o['date'] == day(DateTime.now())).toList();
          final revenue = sum(list);
          final trend = <String, double>{};
          final sold = <String, int>{};
          for (final o in list.reversed) {
            final key = (o['date'] as String).substring(0, monthly ? 7 : 10);
            trend[key] = (trend[key] ?? 0) + (o['total'] as num);
            for (final i in o['items']) {
              sold[i['name']] = (sold[i['name']] ?? 0) + (i['qty'] as int);
            }
          }
          final top = sold.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
          final peak = trend.values.fold(0.0, (a, b) => a > b ? a : b);
          final lowCount = menu.where((i) => i.active && store.stock[i.name]! > 0 && store.stock[i.name]! <= store.low[i.name]!).length;
          final outCount = menu.where((i) => i.active && store.stock[i.name] == 0).length;
          final stats = {
            'Period revenue': rs(revenue),
            'Orders processed': '${list.length}',
            'Average order value': rs(list.isEmpty ? 0 : revenue / list.length),
            'Today’s revenue': rs(sum(today)),
            'Low-stock items': '$lowCount',
            'Out of stock': '$outCount',
          };
          final dishes = menu.where((i) {
            final s = store.stock[i.name]!;
            final match = filter == 'All' || (filter == 'Out' ? s == 0 : s > 0 && s <= store.low[i.name]!);
            return i.active && match && i.name.toLowerCase().contains(dish);
          });
          final recent = list.where((o) => '${o['customer']} ${o['invoice']} ${o['table']}'.toLowerCase().contains(search)).take(12);
          final width = (MediaQuery.sizeOf(context).width - 36) / 2;
          final filters = Card(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Wrap(spacing: 8, children: [
                OutlinedButton.icon(onPressed: () => pick(true), icon: const Icon(Icons.calendar_today, size: 16), label: Text(from == null ? 'From' : day(from!))),
                OutlinedButton.icon(onPressed: () => pick(false), icon: const Icon(Icons.calendar_today, size: 16), label: Text(to == null ? 'To' : day(to!))),
                TextButton(onPressed: () => setState(() => from = to = null), child: const Text('Reset')),
                TextButton.icon(onPressed: () => copyCsv(list), icon: const Icon(Icons.copy), label: const Text('Copy CSV')),
              ]),
            ),
          );
          Widget stat(String key) {
            final color = slices[stats.keys.toList().indexOf(key) % 5];
            return SizedBox(
              width: width,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    CircleAvatar(radius: 16, backgroundColor: color.withAlpha(40), child: Icon(const {'Orders processed': Icons.receipt_long, 'Average order value': Icons.calculate, 'Today’s revenue': Icons.today, 'Low-stock items': Icons.warning_amber, 'Out of stock': Icons.remove_shopping_cart}[key] ?? Icons.currency_rupee, size: 18, color: color)),
                    const SizedBox(height: 10),
                    Text(key, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                    Text(stats[key]!, maxLines: 1, overflow: TextOverflow.ellipsis, style: serif.copyWith(fontSize: 20)),
                  ]),
                ),
              ),
            );
          }

          Widget page(List<Widget> children) => ListView(padding: const EdgeInsets.all(12), children: children);

          final overview = page([
            filters,
            Container(
              margin: const EdgeInsets.all(4),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF1E6B4D), Color(0xFF12382A)]), borderRadius: BorderRadius.circular(18)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Period revenue', style: TextStyle(color: Colors.white70)),
                Text(rs(revenue), style: serif.copyWith(fontSize: 34, color: gold)),
                Text('From ${list.length} orders', style: const TextStyle(color: Colors.white)),
              ]),
            ),
            Wrap(spacing: 12, children: [for (final k in stats.keys.skip(1)) stat(k)]),
            if (lowCount + outCount > 0)
              Card(child: ListTile(leading: const Icon(Icons.notifications_active, color: gold), title: Text('${lowCount + outCount} dishes need restocking'), trailing: const Icon(Icons.chevron_right), onTap: () => setState(() => tab = 2))),
          ]);

          final analytics = page([
            filters,
            panel('Revenue performance', [
              Wrap(spacing: 8, children: [
                for (final m in [false, true]) ChoiceChip(label: Text(m ? 'Monthly' : 'Daily'), selected: monthly == m, onSelected: (_) => setState(() => monthly = m)),
              ]),
              const SizedBox(height: 10),
              if (trend.isEmpty) const Text('No sales in this period') else ...[
                Text('Peak ${rs(peak)}', style: const TextStyle(fontSize: 11)),
                SizedBox(height: 150, child: CustomPaint(painter: LineChart(trend.values.toList().reversed.take(7).toList().reversed.toList()))),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(trend.keys.toList().reversed.take(7).last), Text(trend.keys.last)]),
              ],
            ]),
            panel('Product mix', [
              if (top.isEmpty) const Text('No dishes sold in this period') else ...[
                Center(child: SizedBox(width: 170, height: 170, child: CustomPaint(painter: Donut([for (final e in top.take(5)) e.value])))),
                Wrap(alignment: WrapAlignment.center, spacing: 12, children: [
                  for (final (n, e) in top.take(5).indexed) Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.circle, size: 10, color: slices[n]), const SizedBox(width: 4), Text(e.key)]),
                ]),
              ],
            ]),
            panel('Top customer favourites', [
              for (final (n, e) in top.take(5).indexed)
                ListTile(contentPadding: EdgeInsets.zero, leading: CircleAvatar(backgroundColor: slices[n].withAlpha(50), child: Text('#${n + 1}')), title: Text(e.key), trailing: Text('${e.value} sold', style: const TextStyle(color: mint))),
              if (top.isEmpty) const Text('No dishes sold in this period'),
            ]),
          ]);

          final inventory = page([
            Card(color: gold, child: ListTile(leading: const Icon(Icons.restaurant_menu, color: deep), title: const Text('Menu manager', style: TextStyle(color: deep, fontWeight: FontWeight.bold)), subtitle: const Text('Add, edit or remove dishes', style: TextStyle(color: deep)), trailing: const Icon(Icons.chevron_right, color: deep), onTap: () => open(context, MenuPage(store)))),
            TextField(decoration: const InputDecoration(hintText: 'Search dish...', prefixIcon: Icon(Icons.search)), onChanged: (v) => setState(() => dish = v.toLowerCase())),
            Wrap(spacing: 8, children: [
              for (final f in ['All', 'Low', 'Out']) ChoiceChip(label: Text(f), selected: filter == f, onSelected: (_) => setState(() => filter = f)),
            ]),
            if (dishes.isEmpty) const Padding(padding: EdgeInsets.all(24), child: Center(child: Text('No dishes match'))),
            for (final i in dishes)
              Card(
                child: ListTile(
                  onTap: () => edit(i),
                  leading: ClipRRect(borderRadius: BorderRadius.circular(10), child: SizedBox(width: 48, height: 48, child: picture(i))),
                  title: Text(i.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    store.stock[i.name] == 0 ? 'Out of stock' : '${store.stock[i.name]} left, alert at ${store.low[i.name]}',
                    style: TextStyle(color: store.stock[i.name]! <= store.low[i.name]! ? Colors.redAccent : mint),
                  ),
                  trailing: OutlinedButton(onPressed: () async {
                    final saved = await store.restock(i.name);
                    if (saved && context.mounted) toast(context, 'Saved: 10 added to ${i.name}');
                  }, child: const Text('+10')),
                ),
              ),
          ]);

          final orders = page([
            filters,
            TextField(decoration: const InputDecoration(hintText: 'Search customer, invoice, table...', prefixIcon: Icon(Icons.search)), onChanged: (v) => setState(() => search = v.toLowerCase())),
            if (recent.isEmpty) const Padding(padding: EdgeInsets.all(24), child: Center(child: Text('No orders found'))),
            for (final o in recent)
              Card(
                child: ListTile(
                  leading: CircleAvatar(backgroundColor: deep, child: Text('#${o['token']}', style: const TextStyle(color: gold, fontSize: 12))),
                  title: Text('${o['customer']}, ${rs(o['total'])}'),
                  subtitle: Text('${o['date']} ${o['time']}, table ${o['table']}, ${o['payment']}'),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(tooltip: 'Preview invoice', icon: const Icon(Icons.visibility_outlined), onPressed: () => preview(o)),
                    IconButton(tooltip: 'Share invoice', icon: const Icon(Icons.share), onPressed: () => shareReceipt(o)),
                  ]),
                  onTap: () => preview(o),
                ),
              ),
          ]);

          return Scaffold(
            appBar: AppBar(automaticallyImplyLeading: false, title: Text(const ['Overview', 'Analytics', 'Inventory', 'Orders'][tab], style: serif), actions: [IconButton(tooltip: 'Sign out', icon: const Icon(Icons.logout), onPressed: () {
            adminPass = '';
            Navigator.pop(context);
          })]),
            body: IndexedStack(index: tab, children: [overview, analytics, inventory, orders]),
            bottomNavigationBar: NavigationBar(
              selectedIndex: tab,
              onDestinationSelected: (n) => setState(() => tab = n),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Overview'),
                NavigationDestination(icon: Icon(Icons.insights), label: 'Analytics'),
                NavigationDestination(icon: Icon(Icons.inventory_2_outlined), selectedIcon: Icon(Icons.inventory_2), label: 'Inventory'),
                NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Orders'),
              ],
            ),
          );
        },
      ),
    );
  }
}

class MenuPage extends StatefulWidget {
  final Store store;
  const MenuPage(this.store, {super.key});
  @override
  State<MenuPage> createState() => _MenuState();
}

class _MenuState extends State<MenuPage> {
  Store get store => widget.store;
  final search = TextEditingController();

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 2,
        child: ListenableBuilder(
          listenable: store,
          builder: (context, _) => Scaffold(
            appBar: AppBar(backgroundColor: deep, foregroundColor: Colors.white, title: const Text('Menu manager', style: serif), bottom: const TabBar(labelColor: gold, unselectedLabelColor: Colors.white70, indicatorColor: gold, tabs: [Tab(text: 'On menu'), Tab(text: 'Removed')])),
            floatingActionButton: FloatingActionButton.extended(backgroundColor: gold, foregroundColor: deep, onPressed: () => open(context, ItemForm(store)), icon: const Icon(Icons.add), label: const Text('Add item')),
            body: Column(children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                child: TextField(
                  controller: search,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search dish or category...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: search.text.isEmpty ? null : IconButton(tooltip: 'Clear', icon: const Icon(Icons.close), onPressed: () => setState(search.clear)),
                  ),
                ),
              ),
              Expanded(child: TabBarView(children: [rows(context, true), rows(context, false)])),
            ]),
          ),
        ),
      );

  Widget rows(BuildContext context, bool active) {
    final text = search.text.trim().toLowerCase();
    final list = menu.where((i) => i.active == active && '${i.name} ${i.category}'.toLowerCase().contains(text)).toList();
    if (list.isEmpty && text.isNotEmpty) return const Center(child: Text('No dishes match your search'));
    if (list.isEmpty) return Center(child: Text(active ? 'No dishes on the menu. Tap Add item.' : 'Nothing has been removed.'));
    return ListView(padding: const EdgeInsets.fromLTRB(12, 12, 12, 90), children: [
      for (final i in list)
        Card(
          child: ListTile(
            leading: ClipRRect(borderRadius: BorderRadius.circular(10), child: SizedBox(width: 52, height: 52, child: picture(i))),
            title: Text(i.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${i.category}, Rs ${i.price}'),
            onTap: () => open(context, ItemForm(store, item: i)),
            trailing: active
                ? IconButton(tooltip: 'Remove from menu', icon: const Icon(Icons.delete_outline, color: Colors.red), onPressed: () => remove(context, i))
                : Row(mainAxisSize: MainAxisSize.min, children: [
                    TextButton(
                      onPressed: () async {
                        final saved = await store.setActive(i, true);
                        if (saved && context.mounted) toast(context, 'Restored "${i.name}"');
                      },
                      child: const Text('Restore'),
                    ),
                    IconButton(tooltip: 'Delete permanently', icon: const Icon(Icons.delete_forever, color: Colors.red), onPressed: () => erase(context, i)),
                  ]),
          ),
        ),
    ]);
  }

  Future<void> erase(BuildContext context, Item i) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('Delete ${i.name} permanently?'),
        content: const Text('This cannot be undone. Past sales stay in reports.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          FilledButton(style: FilledButton.styleFrom(backgroundColor: Colors.red), onPressed: () => Navigator.pop(c, true), child: const Text('Delete')),
        ],
      ),
    );
    if (yes == true && context.mounted) {
      final saved = await store.deleteForever(i);
      if (saved && context.mounted) toast(context, 'Permanently deleted "${i.name}"');
    }
  }

  Future<void> remove(BuildContext context, Item i) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('Remove ${i.name}?'),
        content: const Text('Cashiers will no longer see it. Past sales stay in reports, and you can restore it later.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Keep')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Remove')),
        ],
      ),
    );
    if (yes == true && context.mounted) {
      final saved = await store.setActive(i, false);
      if (saved && context.mounted) toast(context, 'Removed "${i.name}"');
    }
  }
}

class ItemForm extends StatefulWidget {
  final Store store;
  final Item? item;
  const ItemForm(this.store, {super.key, this.item});
  @override
  State<ItemForm> createState() => _ItemState();
}

class _ItemState extends State<ItemForm> {
  late String name = widget.item?.name ?? '';
  late String price = '${widget.item?.price ?? ''}';
  late String stock = '${widget.item == null ? 20 : widget.store.stock[widget.item!.name]}';
  late String low = '${widget.item == null ? 5 : widget.store.low[widget.item!.name]}';
  late String category = widget.item?.category ?? 'Indian';
  late Uint8List? photo = widget.item?.photo;

  Future<void> choose() async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery, maxWidth: 600, imageQuality: 70);
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (mounted) setState(() => photo = bytes);
  }

  Future<void> newCategory() async {
    var text = '';
    final value = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('New category'),
        content: TextField(autofocus: true, maxLength: 20, decoration: const InputDecoration(hintText: 'For example, Desserts'), onChanged: (v) => text = v),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(c, text.trim()), child: const Text('Add')),
        ],
      ),
    );
    if (value == null || !mounted) return;
    if (!RegExp(r'^[A-Za-z0-9 &()-]{2,20}$').hasMatch(value) || value.toLowerCase() == 'all') {
      return toast(context, 'Use 2 to 20 English letters or numbers, not "All"', error: true);
    }
    setState(() => category = categories().firstWhere((c) => c.toLowerCase() == value.toLowerCase(), orElse: () => value));
  }

  Future<void> submit() async {
    final clean = name.trim();
    final p = int.tryParse(price), s = int.tryParse(stock), l = int.tryParse(low);
    String? error;
    if (!RegExp(r'^[A-Za-z0-9 &()-]{2,30}$').hasMatch(clean)) {
      error = 'Name: 2 to 30 English letters or numbers';
    } else if (widget.item == null && menu.any((i) => i.name.toLowerCase() == clean.toLowerCase())) {
      error = 'That dish exists. Check the Removed tab.';
    } else if (p == null || p < 1 || p > 100000) {
      error = 'Price must be a whole number from 1 to 100000';
    } else if (s == null || l == null || s < 0 || l < 0) {
      error = 'Stock and alert must be 0 or more';
    }
    if (error != null) {
      toast(context, error, error: true);
      return;
    }
    const icons = {'Indian': '🍛', 'Burgers': '🍔', 'Sides': '🍟', 'Beverages': '🥤'};
    final saved = await widget.store.upsert(Item(clean, category, icons[category] ?? '🍽️', p!, s!, l!, photo));
    if (!saved || !mounted) return;
    toast(context, widget.item == null ? 'Added new item "$clean"' : 'Changes saved for "$clean"');
    Navigator.pop(context);
  }

  Widget field(String label, String value, ValueChanged<String> changed, {bool number = true, bool enabled = true}) => Padding(
        padding: const EdgeInsets.only(top: 14),
        child: TextFormField(initialValue: value, enabled: enabled, keyboardType: number ? TextInputType.number : TextInputType.text, decoration: InputDecoration(labelText: label), onChanged: changed),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(widget.item == null ? 'Add item' : 'Edit item', style: serif)),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          GestureDetector(
            onTap: choose,
            child: Container(
              height: 170,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(color: cream, borderRadius: BorderRadius.circular(18), border: Border.all(color: green)),
              child: photo != null
                  ? Image.memory(photo!, fit: BoxFit.cover, width: double.infinity, gaplessPlayback: true)
                  : widget.item != null
                      ? picture(widget.item!)
                      : const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_a_photo, color: green, size: 36), Text('Add a photo (optional)')]),
            ),
          ),
          TextButton.icon(onPressed: choose, icon: const Icon(Icons.photo_library), label: const Text('Choose from gallery')),
          field('Dish name', name, (v) => name = v, number: false, enabled: widget.item == null),
          field('Price (Rs)', price, (v) => price = v),
          const SizedBox(height: 14),
          Wrap(spacing: 8, children: [
            for (final c in <String>{...categories(), category}) ChoiceChip(label: Text(c), selected: category == c, onSelected: (_) => setState(() => category = c)),
            ActionChip(avatar: const Icon(Icons.add, size: 18), label: const Text('New category'), onPressed: newCategory),
          ]),
          field('Stock', stock, (v) => stock = v),
          field('Low-stock alert at', low, (v) => low = v),
          const SizedBox(height: 20),
          FilledButton(onPressed: submit, child: Text(widget.item == null ? 'Add to menu' : 'Save changes')),
        ]),
      );
}