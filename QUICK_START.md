# 🚀 Быстрый старт - Сборка и установка

## Android (готово ✅)

### Установка APK:
1. Файл находится: `build/app/outputs/flutter-apk/app-release.apk`
2. Скопируйте на Android устройство
3. Откройте файл → Разрешите установку из неизвестных источников
4. Установите

**Или пересоберите:**
```bash
flutter build apk
```

---

## iOS (онлайн сборка 🌐)

### Самый простой способ (бесплатно):

#### 1. Загрузите проект на GitHub
```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/ваш-username/somnaapp.git
git push -u origin main
```

#### 2. Зарегистрируйтесь на Codemagic
- Перейдите: [codemagic.io](https://codemagic.io)
- Sign up через GitHub
- 500 минут бесплатно каждый месяц

#### 3. Добавьте приложение
- Add application → выберите репозиторий
- Flutter App → Start your first build

#### 4. Скачайте IPA файл
- После сборки скачайте `.ipa` файл

#### 5. Установите на iPhone

**Вариант A: AltStore (бесплатно, для себя)**
1. Скачайте [AltStore](https://altstore.io)
2. Установите на компьютер
3. Подключите iPhone → Install AltStore
4. Откройте IPA в AltStore на iPhone
5. ⚠️ Обновляйте каждые 7 дней

**Вариант B: TestFlight (для тестеров)**
1. Оплатите Apple Developer ($99/год)
2. Настройте в Codemagic → TestFlight
3. Пригласите тестеров
4. Они установят через приложение TestFlight

**Вариант C: Diawi (быстро, для тестирования)**
1. Загрузите IPA на [diawi.com](https://www.diawi.com)
2. Получите ссылку
3. Откройте на iPhone в Safari
4. Install

---

## 🎨 Цветовая схема приложения

Все новые экраны используют брендовые цвета:
- **Основной:** `#01287D` (brandBlue)
- **Серый:** `#D7D2D2` (brandGray)
- **Белый:** `#FFFFFF` (brandWhite)

---

## 📱 Функции приложения

### Для пользователей:
- ✅ Просмотр товаров
- ✅ Добавление в избранное
- ✅ Добавление в корзину
- ✅ Изменение количества
- ✅ Оформление заказа
- ✅ Авторизация/регистрация

### Для администраторов:
- ✅ Управление товарами
- ✅ Добавление новых товаров
- ✅ Редактирование товаров
- ✅ Удаление товаров
- ✅ Выбор иконок

---

## 🔐 Тестовые аккаунты

### Создайте при регистрации:

**Пользователь:**
- Выберите роль: "Пользователь"
- Доступ: главная, избранное, корзина, профиль

**Администратор:**
- Выберите роль: "Администратор"
- Доступ: всё + админ-панель

---

## 📦 Структура проекта

```
lib/
├── models/              # Модели данных
│   ├── app_user.dart    # Пользователь с ролью
│   ├── product.dart     # Товар
│   ├── cart_item.dart   # Элемент корзины
│   ├── order.dart       # Заказ
│   └── user_role.dart   # Роли
├── services/            # Бизнес-логика
│   ├── auth_local_service.dart
│   ├── cart_service.dart
│   ├── favorites_service.dart
│   └── product_service.dart
├── screens/             # Экраны
│   ├── admin/           # Админ-панель
│   ├── auth/            # Авторизация
│   ├── cart/            # Корзина
│   ├── checkout/        # Оформление заказа
│   ├── favorites/       # Избранное
│   └── home/            # Главная
└── widgets/             # Компоненты
    └── product_card.dart
```

---

## 🛠️ Команды разработки

```bash
# Получить зависимости
flutter pub get

# Запустить на эмуляторе
flutter run

# Собрать Android APK
flutter build apk

# Проверить код
flutter analyze

# Очистить кэш
flutter clean
```

---

## 📖 Документация

- `FEATURES.md` - Список всех функций
- `IOS_BUILD_GUIDE.md` - Подробно про iOS сборку на Mac
- `IOS_ONLINE_BUILD.md` - Онлайн сборка iOS без Mac
- `FLUTTER_GUIDE.md` - Основы Flutter
- `COMPONENTS_GUIDE.md` - Компоненты приложения

---

## 💡 Советы

### Для быстрого тестирования:
- Используйте Android эмулятор
- Или соберите APK и установите на телефон

### Для iOS без Mac:
- Codemagic - лучший вариант
- 500 минут бесплатно хватит на много сборок
- AltStore для личного использования

### Для продакшена:
- Оплатите Apple Developer ($99/год)
- Используйте TestFlight для бета-тестирования
- Публикуйте в App Store и Google Play

---

## 🆘 Проблемы?

### Android не устанавливается:
- Разрешите установку из неизвестных источников
- Проверьте версию Android (минимум 5.0)

### iOS сборка не работает:
- Проверьте Bundle ID (должен быть уникальным)
- Убедитесь, что добавили Apple Developer credentials
- Проверьте логи в Codemagic

### Приложение крашится:
- Проверьте логи: `flutter logs`
- Пересоберите: `flutter clean && flutter build apk`

---

## 📞 Поддержка

- [Flutter Documentation](https://docs.flutter.dev/)
- [Codemagic Support](https://docs.codemagic.io/)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
