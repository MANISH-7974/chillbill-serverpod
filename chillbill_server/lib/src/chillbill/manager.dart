import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

// The manager PIN is stored as the Serverpod Cloud password "managerPin".
Future<void> requireManager(Session session, String pin) async {
  final expected = await session.serverpod.getPassword('managerPin');
  if (expected == null || expected.isEmpty || pin != expected) {
    throw BillException(message: 'Wrong manager PIN.');
  }
}

// The cafe is in India, so days are counted in IST (UTC+5:30).
DateTime istOf(DateTime utc) => utc.toUtc().add(const Duration(hours: 5, minutes: 30));

String dayKey(DateTime utc) => istOf(utc).toIso8601String().substring(0, 10);