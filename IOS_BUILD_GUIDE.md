# Руководство по сборке iOS версии

## ⚠️ Важно
Сборка iOS приложений возможна **только на macOS** с установленным Xcode.

## Требования для iOS сборки

### 1. Оборудование
- Mac компьютер (MacBook, iMac, Mac Mini и т.д.)
- Минимум 8 GB RAM
- 20+ GB свободного места на диске

### 2. Программное обеспечение
- macOS 12.0 или новее
- Xcode 14.0 или новее (из App Store)
- Flutter SDK
- CocoaPods (устанавливается автоматически)

## Шаги для сборки на macOS

### 1. Установка Xcode
```bash
# Установите Xcode из App Store
# После установки запустите:
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

### 2. Установка CocoaPods
```bash
sudo gem install cocoapods
```

### 3. Подготовка проекта
```bash
cd ios
pod install
cd ..
```

### 4. Сборка iOS приложения

#### Для симулятора (тестирование)
```bash
flutter build ios --simulator
```

#### Для реального устройства (требуется Apple Developer аккаунт)
```bash
flutter build ios
```

#### Создание IPA файла для распространения
```bash
flutter build ipa
```

## Тестирование на симуляторе

### 1. Запуск симулятора
```bash
open -a Simulator
```

### 2. Запуск приложения
```bash
flutter run
```

## Тестирование на реальном устройстве

### 1. Подключите iPhone/iPad через USB

### 2. Проверьте подключенные устройства
```bash
flutter devices
```

### 3. Запустите приложение
```bash
flutter run -d <device-id>
```

## Публикация в App Store

### Требования:
1. Apple Developer аккаунт ($99/год)
2. Настроенные сертификаты и профили
3. Заполненная информация в App Store Connect

### Шаги:
1. Откройте проект в Xcode:
   ```bash
   open ios/Runner.xcworkspace
   ```

2. Настройте Bundle Identifier и Team

3. Создайте архив:
   - Product → Archive

4. Загрузите в App Store Connect:
   - Window → Organizer → Distribute App

## Альтернативные способы тестирования iOS

### 1. Использование облачных сервисов
- **Codemagic** - CI/CD для Flutter с поддержкой iOS
- **Bitrise** - облачная сборка iOS приложений
- **GitHub Actions** с macOS runners

### 2. Аренда Mac в облаке
- **MacStadium**
- **MacinCloud**
- **AWS EC2 Mac instances**

### 3. Использование Flutter Web
Для быстрого тестирования UI можно использовать веб-версию:
```bash
flutter run -d chrome
```

## Текущий статус проекта

✅ **Android APK** - собран успешно
- Файл: `build/app/outputs/flutter-apk/app-release.apk`
- Размер: 46.3 MB
- Готов к установке на Android устройства

❌ **iOS** - требуется macOS для сборки
- Проект готов к сборке
- Все зависимости настроены
- Нужен только Mac для компиляции

## Проверка готовности iOS проекта

Даже на Windows можно проверить конфигурацию:
```bash
flutter doctor
```

Вывод покажет статус iOS toolchain.

## Рекомендации

1. **Для разработки**: используйте Android эмулятор на Windows
2. **Для тестирования iOS**: используйте облачные сервисы или арендуйте Mac
3. **Для продакшена**: инвестируйте в Mac Mini для CI/CD

## Полезные ссылки

- [Flutter iOS Setup](https://docs.flutter.dev/get-started/install/macos#ios-setup)
- [Xcode Download](https://developer.apple.com/xcode/)
- [App Store Connect](https://appstoreconnect.apple.com/)
- [Codemagic CI/CD](https://codemagic.io/)
