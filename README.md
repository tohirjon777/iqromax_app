# IQROMAX Mobile (Flutter MVP)

Ushbu repository IQROMAX mobil ilovasi uchun **Android-first**, modul arxitekturali Flutter boshlang'ich loyihasini beradi.

## Qamrov (MVP skeleti)

- Rol switch: **Bola / Ota-ona / O'qituvchi**
- Modullar:
  - Practice (cheksiz generator + XP/Level)
  - Olympiad
  - Live Classroom (jadval, abacus placeholder)
  - Wallet + Payout flow (UI skeleton)
  - Referral (pending/confirmed bonus)
  - Reports, Downloads, Support
- Parent profilida to'lov tugmasi yo'q.
- Brendga mos tema: yashil + oltin accent, oq fon.

> Eslatma: bu commit backend integratsiyasiz, ishlab chiqish uchun tayyor **frontend foundation**.

## Loyiha tuzilmasi

```text
lib/
  core/                 # umumiy enum/theme
  features/
    home/               # app shell + role-based tabs
    practice/           # generator + XP/Level demo
    live/ wallet/ ...   # qolgan modullar uchun sahifa skeleti
  shared/widgets/       # qayta ishlatiladigan UI
```

## Keyingi bosqichlar (roadmap bo'yicha)

1. Auth: SMS OTP + Telegram connect + device binding.
2. API layer: user/profile/class/wallet/referral/live endpointlar.
3. Payments: Click/Payme/Stripe callbacklari.
4. Live stack: WebRTC (teacher video/audio, student audio-only).
5. File service: PDF/XLSX download + cache.
6. Push + Telegram notifications triggerlar.

## Ishga tushirish

```bash
flutter pub get
flutter run -d android
```

Agar Flutter SDK o'rnatilmagan bo'lsa, avval `flutter` CLI ni o'rnatib PATH ga qo'shing.
