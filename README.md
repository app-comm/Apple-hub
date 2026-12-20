# Apple Hub 🍎

A complete Flutter storefront app for **Apple Hub** — an authorized Apple reseller in Kampala, Uganda.

## Screens
- **Home** – hero iPhone 16 Pro banner, search, category chips, featured product grid
- **Product Details** – image carousel, finish & storage selectors, AppleCare+ add-on, Pro highlights, quantity stepper, Add to Bag / Buy Now
- **Bag** – cart with quantity steppers and order totals
- **Checkout** – 3-step stepper (Details → Delivery → Payment), shipping address, delivery method, Mobile Money / Card / Apple Pay / Cash on Delivery, order summary
- **Order Success** – confirmation with order number
- **Profile** – account placeholder (Twesigye Valentine · +256794737318)

## Run
First time only (adds the android/ and ios/ folders, keeps lib/):
```bash
flutter create .
```
```bash
flutter pub get
flutter run
```

## Build release
```bash
flutter build apk --release        # Android
flutter build appbundle --release  # Play Store
```

Use the sun/moon button in the header to switch between light and dark themes. The Flutter asset bundle includes only the eight product images shown in the catalog; unused image files are left out of the web download.

## Structure
```
lib/
├── core/       constants (brand colors, owner info, price formatting) & theme
├── models/     Product, Finish, StorageOption, Highlight
├── data/       product catalog
├── state/      Cart and theme (ChangeNotifier via provider)
├── widgets/    shared UI (header, product card, qty stepper, badges)
└── screens/    Home, Details, Checkout, Success, Bag, Catalog, Profile
```

All prices are in **UGX**. Delivery is free for all orders in Kampala.
