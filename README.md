# ChillBill

A café POS app built with **Flutter** and a **Serverpod** backend, made for **Flutter Hackathon 2.0** (GDGoC MITS Gwalior × Flutter Gwalior, tech partner Serverpod).

- **Live API (Serverpod Cloud):** https://chillbill-manish-26.api.serverpod.space
- **Live app (web):** https://chillbill-manish-26.serverpod.space
- **Demo video:** https://drive.google.com/file/d/1L-vQJPrg7JndvnATJxkZC81m4GHodENw/view?usp=sharing
- **Author:** Manish Kushwah (individual entry)

## What it does

**Cashier**
- Menu board with categories, photos and live stock
- Billing with discount, GST (0 / 5 / 12 %) and Cash / UPI / Card payment
- PDF invoice with preview and share

**Manager** (login: `admin` + PIN checked on the server)
- Dashboard with 4 tabs: Overview, Analytics, Inventory, Orders
- Menu manager: add, edit, remove, restore, permanent delete, custom categories, photos
- Stock tracking with low-stock alerts

## How Serverpod powers it

| Part | What Serverpod does |
|---|---|
| Models | `Dish`, `Bill`, `BillItem`, `DashboardStats`, `BillException` (`.spy.yaml`) |
| Database | PostgreSQL on Serverpod Cloud, with migrations |
| `MenuEndpoint` | `list`, `save`, `setActive`, `remove`. The first call seeds 24 default dishes. |
| `BillEndpoint` | `place`, `recent`, `setStatus`, `stats` |
| Generated client | The Flutter app calls the endpoints through the generated `chillbill_client` |
| Cloud password | The manager PIN is stored as a Serverpod Cloud password (`managerPin`), not in the code |

Server-side rules:
- `place` runs in a **database transaction**. It uses the server's own prices, checks stock and decrements it, so the app cannot change prices.
- Manager endpoints (`save`, `setActive`, `remove`, `stats`) require the PIN.
- Days are counted in **IST (UTC+5:30)**.

## Real-time-style sync

- One phone places an order and another phone shows it, because the server is the source of truth.
- The app refreshes from the server every 20 seconds, and the cloud icon in the app bar forces a sync.
- **Offline-first:** orders placed without internet are queued on the device and sent when the connection returns. The cloud icon shows the pending count.
- Dish photos are stored on the server, so they show on every device.
- Menu changes and manager login need internet.

## Project structure

```
chillbill_flutter/   Flutter app (lib/main.dart, lib/client.dart, assets/)
chillbill_server/    Serverpod server (lib/src/chillbill/ models and endpoints, migrations/)
chillbill_client/    Generated Serverpod client package
```

## Run it yourself

Requirements: Flutter, Dart and the Serverpod CLI (4.2.0).

**1. Server (local)**
```
cd chillbill_server
serverpod generate
serverpod start
```
Local runs need a `managerPin` entry in `chillbill_server/config/passwords.yaml` (this file must never be committed).

**2. Flutter app**
- Set `apiUrl` in `chillbill_flutter/assets/config.json` to your server URL.
```
cd chillbill_flutter
flutter pub get
flutter run
```

**3. Deploy to Serverpod Cloud**
```
cd chillbill_server
scloud password set managerPin "<your PIN>" -p <project>
scloud deploy <project>
```

## Tech

Flutter, Dart, Serverpod 4.2.0, PostgreSQL (Serverpod Cloud), `shared_preferences`, `pdf`, `printing`, `image_picker`.

## Origin

ChillBill began as an offline college SIP project and was rebuilt with a Serverpod backend for this hackathon.
