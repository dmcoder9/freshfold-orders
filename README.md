# FreshFold Orders

A Flutter app for a fictional laundry pickup service, FreshFold. Customers see their laundry orders, filter them by status, and open an order to see its price breakdown (subtotal, promo discount, 7.5% VAT, delivery fee, total).

Orders are loaded from `assets/data/orders.json`, an export of the November 2026 orders from the backend. All data is fictional: no real customers, names or addresses.

## Team rules

- The backend JSON format (prices as naira numbers) must not change.
- No new third-party dependencies without a security review.
- Customer-facing totals must match the payment provider's charged amount exactly.

## Run it

```
flutter pub get
flutter run
```

## Tests

```
flutter test
```
