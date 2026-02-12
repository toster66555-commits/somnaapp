# Сборка iOS приложения онлайн и установка на iPhone

## 🎯 Лучший способ: Codemagic CI/CD

[Codemagic](https://codemagic.io) - это облачный сервис для сборки Flutter приложений, включая iOS, **без необходимости иметь Mac**.

### ✅ Преимущества:
- **500 бесплатных минут** сборки каждый месяц
- Не нужна кредитная карта для начала
- Поддержка iOS, Android, Web, macOS, Linux
- Автоматическая сборка при push в Git
- Встроенная поддержка TestFlight и App Store

---

## 📋 Пошаговая инструкция

### Шаг 1: Подготовка проекта

1. **Создайте Git репозиторий** (если еще нет):
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   ```

2. **Загрузите проект на GitHub/GitLab/Bitbucket**:
   ```bash
   # Для GitHub:
   git remote add origin https://github.com/ваш-username/somnaapp.git
   git push -u origin main
   ```

### Шаг 2: Регистрация в Codemagic

1. Перейдите на [codemagic.io](https://codemagic.io)
2. Нажмите **"Sign up for free"**
3. Войдите через GitHub/GitLab/Bitbucket
4. Разрешите доступ к вашим репозиториям

### Шаг 3: Добавление приложения

1. В Codemagic нажмите **"Add application"**
2. Выберите ваш репозиторий `somnaapp`
3. Выберите **"Flutter App"**
4. Codemagic автоматически определит настройки

### Шаг 4: Настройка iOS сборки

#### Вариант A: Через Workflow Editor (проще)

1. Откройте ваше приложение в Codemagic
2. Перейдите в **"Workflow Editor"**
3. В разделе **"Build"**:
   - Platform: выберите **iOS**
   - Build mode: **Release**
4. В разделе **"Distribution"**:
   - Выберите способ распространения (см. ниже)

#### Вариант B: Через codemagic.yaml (продвинутый)

Создайте файл `codemagic.yaml` в корне проекта:

```yaml
workflows:
  ios-workflow:
    name: iOS Workflow
    max_build_duration: 60
    environment:
      flutter: stable
      xcode: latest
    scripts:
      - name: Get Flutter packages
        script: flutter pub get
      - name: Build iOS
        script: flutter build ipa --release
    artifacts:
      - build/ios/ipa/*.ipa
```

---

## 📱 Способы установки на iPhone

### Способ 1: TestFlight (Рекомендуется) ⭐

**Для чего:** Бета-тестирование, до 10,000 тестеров

**Требования:**
- Apple Developer аккаунт ($99/год)
- Приложение TestFlight на iPhone

**Шаги:**

1. **Зарегистрируйтесь в Apple Developer Program**:
   - Перейдите на [developer.apple.com](https://developer.apple.com)
   - Нажмите "Account" → "Enroll"
   - Оплатите $99/год

2. **Настройте в Codemagic**:
   - В настройках workflow выберите **"TestFlight"**
   - Добавьте Apple Developer credentials:
     - App Store Connect API key
     - Bundle ID (например: `com.somna.app`)

3. **Пригласите тестеров**:
   - Зайдите в [App Store Connect](https://appstoreconnect.apple.com)
   - Выберите ваше приложение
   - TestFlight → External Testing
   - Добавьте email тестеров или создайте публичную ссылку

4. **Установка на iPhone**:
   - Установите [TestFlight](https://apps.apple.com/app/testflight/id899247664) из App Store
   - Откройте приглашение по email или ссылке
   - Нажмите "Install"

### Способ 2: Ad Hoc Distribution (Без Apple Developer)

**Для чего:** Тестирование на конкретных устройствах (до 100)

**Требования:**
- Бесплатный Apple ID
- UDID устройства

**Шаги:**

1. **Получите UDID iPhone**:
   - Подключите iPhone к компьютеру
   - Откройте iTunes/Finder
   - Нажмите на устройство → "Serial Number" → скопируйте UDID
   
   Или через iPhone:
   - Настройки → Основные → Об этом устройстве
   - Используйте приложение типа "UDID Finder"

2. **Зарегистрируйте устройство**:
   - В [developer.apple.com](https://developer.apple.com)
   - Certificates, IDs & Profiles → Devices
   - Добавьте UDID

3. **Настройте Codemagic**:
   - Добавьте provisioning profile с зарегистрированными устройствами
   - Соберите IPA файл

4. **Установка**:
   - Используйте [Diawi](https://www.diawi.com) для загрузки IPA
   - Отправьте ссылку на iPhone
   - Откройте в Safari → Install

### Способ 3: AltStore (Без Apple Developer, для личного использования)

**Для чего:** Установка на свой iPhone без оплаты

**Требования:**
- Компьютер (Windows/Mac)
- Бесплатный Apple ID
- Обновление каждые 7 дней

**Шаги:**

1. **Установите AltServer**:
   - Скачайте с [altstore.io](https://altstore.io)
   - Установите на компьютер

2. **Установите AltStore на iPhone**:
   - Подключите iPhone к компьютеру
   - Запустите AltServer
   - Install AltStore → выберите устройство
   - Введите Apple ID

3. **Установите ваше приложение**:
   - Скачайте IPA файл с Codemagic
   - Откройте в AltStore на iPhone
   - Нажмите "Install"

4. **Важно:** Обновляйте каждые 7 дней через AltStore

---

## 🔧 Настройка Apple Developer для Codemagic

### Создание App Store Connect API Key

1. Зайдите в [App Store Connect](https://appstoreconnect.apple.com)
2. Users and Access → Keys → App Store Connect API
3. Нажмите "+" для создания нового ключа
4. Скачайте `.p8` файл (сохраните безопасно!)
5. Запомните:
   - Key ID
   - Issuer ID

### Добавление в Codemagic

1. В Codemagic: Teams → Integrations
2. Code signing identities → iOS
3. Добавьте:
   - App Store Connect API key (.p8 файл)
   - Key ID
   - Issuer ID
   - Bundle ID вашего приложения

---

## 💰 Стоимость

### Бесплатные опции:
- ✅ Codemagic: 500 минут/месяц бесплатно
- ✅ AltStore: бесплатно (требует обновления каждые 7 дней)
- ✅ Ad Hoc: бесплатно (до 100 устройств)

### Платные опции:
- 💵 Apple Developer Program: $99/год (для TestFlight и App Store)
- 💵 Codemagic Pro: от $40/месяц (больше минут сборки)

---

## 🎯 Рекомендуемый путь для начала

### Для тестирования (бесплатно):
1. Используйте Codemagic (500 минут бесплатно)
2. Соберите IPA файл
3. Установите через AltStore на свой iPhone

### Для распространения тестерам:
1. Оплатите Apple Developer ($99/год)
2. Используйте TestFlight
3. Пригласите тестеров по email или публичной ссылке

### Для публикации в App Store:
1. Apple Developer аккаунт ($99/год)
2. Настройте Codemagic для автоматической публикации
3. Отправьте на ревью в Apple

---

## 📚 Полезные ссылки

- [Codemagic Documentation](https://docs.codemagic.io/)
- [Flutter iOS Deployment](https://docs.flutter.dev/deployment/ios)
- [TestFlight Guide](https://developer.apple.com/testflight/)
- [App Store Connect](https://appstoreconnect.apple.com/)
- [AltStore](https://altstore.io/)
- [Diawi - IPA Distribution](https://www.diawi.com/)

---

## ⚡ Быстрый старт (5 минут)

1. Загрузите проект на GitHub
2. Зарегистрируйтесь на [codemagic.io](https://codemagic.io)
3. Добавьте репозиторий
4. Нажмите "Start new build"
5. Скачайте IPA файл
6. Установите через AltStore или Diawi

**Готово!** Ваше приложение работает на iPhone без Mac! 🎉
