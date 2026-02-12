# Somna Secra - Flutter E-commerce App

Мобильное приложение для продажи косметических товаров с админ-панелью.

## 🎯 Возможности

### Для пользователей:
- 📱 Просмотр каталога товаров
- ❤️ Избранное
- 🛒 Корзина с изменением количества
- 📦 Оформление заказа
- 👤 Авторизация и регистрация

### Для администраторов:
- ➕ Добавление товаров
- ✏️ Редактирование товаров
- 🗑️ Удаление товаров
- 🎨 Выбор иконок
- 📊 Управление каталогом

## 🚀 Быстрый старт

### Android
```bash
flutter build apk
```
APK файл: `build/app/outputs/flutter-apk/app-release.apk`

### iOS (онлайн сборка)
1. Загрузите проект на GitHub
2. Зарегистрируйтесь на [Codemagic](https://codemagic.io)
3. Добавьте репозиторий
4. Запустите сборку
5. Скачайте IPA файл

Подробнее: [IOS_ONLINE_BUILD.md](IOS_ONLINE_BUILD.md)

## 🎨 Дизайн

Цветовая схема:
- Основной: `#01287D` (синий)
- Серый: `#D7D2D2`
- Белый: `#FFFFFF`

## 📱 Установка

### Android:
- Скопируйте APK на устройство
- Разрешите установку из неизвестных источников
- Установите

### iOS:
- **AltStore** (бесплатно, для себя)
- **TestFlight** (для тестеров, требует Apple Developer $99/год)
- **Diawi** (быстрое тестирование)

Подробнее: [QUICK_START.md](QUICK_START.md)

## 🔐 Роли

При регистрации выберите роль:
- **Пользователь** - доступ к каталогу, избранному, корзине
- **Администратор** - дополнительно админ-панель

## 📦 Технологии

- Flutter 3.x
- Dart 3.x
- shared_preferences (локальное хранилище)
- Material Design 3

## 📚 Документация

- [FEATURES.md](FEATURES.md) - Полный список функций
- [QUICK_START.md](QUICK_START.md) - Быстрый старт
- [IOS_BUILD_GUIDE.md](IOS_BUILD_GUIDE.md) - iOS сборка на Mac
- [IOS_ONLINE_BUILD.md](IOS_ONLINE_BUILD.md) - iOS сборка онлайн
- [FLUTTER_GUIDE.md](FLUTTER_GUIDE.md) - Основы Flutter
- [COMPONENTS_GUIDE.md](COMPONENTS_GUIDE.md) - Компоненты

## 🛠️ Разработка

```bash
# Установка зависимостей
flutter pub get

# Запуск на эмуляторе
flutter run

# Проверка кода
flutter analyze

# Сборка Android
flutter build apk

# Очистка
flutter clean
```

## 📁 Структура

```
lib/
├── models/              # Модели данных
├── services/            # Бизнес-логика
├── screens/             # Экраны приложения
│   ├── admin/           # Админ-панель
│   ├── auth/            # Авторизация
│   ├── cart/            # Корзина
│   ├── checkout/        # Оформление заказа
│   ├── favorites/       # Избранное
│   └── home/            # Главная
└── widgets/             # Переиспользуемые компоненты
```

## 🌐 Онлайн сборка iOS

Используйте [Codemagic](https://codemagic.io):
- ✅ 500 минут бесплатно каждый месяц
- ✅ Не нужен Mac
- ✅ Автоматическая сборка
- ✅ Поддержка TestFlight

Конфигурация: [codemagic.yaml](codemagic.yaml)

## 📄 Лицензия

Учебный проект

## 👨‍💻 Автор

Somna Secra Team
