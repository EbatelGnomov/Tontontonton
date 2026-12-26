# P2P Market TON (Flutter)

Минимальное приложение по 4-му варианту: два экрана (`P2P Market` и `Send`) с передачей данных выбранного предложения, компонентной архитектурой и гибкой flex-вёрсткой.

## Структура проекта

- `lib/main.dart` — точка входа и настройка темы
- `lib/theme/app_theme.dart` — палитра, отступы, радиусы и стили текста
- `lib/models/p2p_offer.dart` — модель объявления P2P
- `lib/data/mock_offers.dart` — тестовые предложения для вкладок `Buy` и `Sell`
- `lib/widgets/` — переиспользуемые компоненты (`AppButton`, `AssetBadge`, `SellerAvatar`, `FilterChipCard`, `MarketTabs`, `VerificationBanner`, `OfferCard`, `FormSectionCard`)
- `lib/screens/` — экраны `P2pMarketScreen` и `SendScreen`

## Запуск

1. Если в папке ещё нет нативных папок (`android/`, `ios/`, `web/`), выполните:
   ```bash
   flutter create .
   ```
   (команда создаст недостающие платформенные файлы и не перезапишет `lib/`).
2. Получите зависимости и запустите:
   ```bash
   flutter pub get
   flutter run
   ```

## Публикация в Git (GitHub / GitLab)

```bash
git init
git add .
git commit -m "Initial commit: P2P Market and Send screens"
git branch -M main
git remote add origin <URL_ВАШЕГО_РЕПОЗИТОРИЯ>
git push -u origin main
```
