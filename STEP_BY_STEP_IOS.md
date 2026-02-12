# 📱 Пошаговая инструкция: iOS сборка и установка

## Вариант 1: Codemagic + AltStore (БЕСПЛАТНО) ⭐

Этот способ не требует оплаты Apple Developer и подходит для личного использования.

---

### Часть 1: Подготовка проекта (5 минут)

#### Шаг 1: Создайте GitHub репозиторий

1. Зайдите на [github.com](https://github.com)
2. Нажмите "New repository"
3. Название: `somnaapp`
4. Выберите "Public" или "Private"
5. Нажмите "Create repository"

#### Шаг 2: Загрузите код на GitHub

Откройте терминал в папке проекта:

```bash
# Инициализируйте Git (если еще не сделано)
git init

# Добавьте все файлы
git add .

# Создайте коммит
git commit -m "Initial commit - Somna Secra app"

# Подключите удаленный репозиторий (замените YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/somnaapp.git

# Загрузите код
git push -u origin main
```

Если просит ветку `master` вместо `main`:
```bash
git branch -M main
git push -u origin main
```

---

### Часть 2: Сборка на Codemagic (10 минут)

#### Шаг 3: Регистрация на Codemagic

1. Перейдите на [codemagic.io](https://codemagic.io)
2. Нажмите **"Sign up for free"**
3. Выберите **"Sign up with GitHub"**
4. Разрешите доступ Codemagic к вашим репозиториям
5. Подтвердите email

#### Шаг 4: Добавьте приложение

1. В Codemagic нажмите **"Add application"**
2. Выберите репозиторий **"somnaapp"**
3. Выберите **"Flutter App"**
4. Нажмите **"Finish: Add application"**

#### Шаг 5: Настройте iOS сборку

1. Откройте ваше приложение в Codemagic
2. Нажмите **"Start new build"**
3. Выберите:
   - **Platform:** iOS
   - **Build mode:** Release
4. Нажмите **"Start new build"**

#### Шаг 6: Дождитесь сборки

- Процесс займет 5-10 минут
- Вы увидите логи в реальном времени
- Статус изменится на ✅ "Success"

#### Шаг 7: Скачайте IPA файл

1. После успешной сборки нажмите на build
2. Перейдите в раздел **"Artifacts"**
3. Скачайте файл **`app.ipa`** или **`Runner.ipa`**
4. Сохраните на компьютер

---

### Часть 3: Установка на iPhone через AltStore (15 минут)

#### Шаг 8: Установите AltServer на компьютер

**Для Windows:**
1. Скачайте с [altstore.io](https://altstore.io)
2. Установите iTunes (если еще нет)
3. Установите iCloud (если еще нет)
4. Запустите AltServer (иконка появится в трее)

**Для Mac:**
1. Скачайте с [altstore.io](https://altstore.io)
2. Переместите в Applications
3. Запустите AltServer (иконка в меню баре)

#### Шаг 9: Установите AltStore на iPhone

1. Подключите iPhone к компьютеру через USB
2. Разблокируйте iPhone
3. Если появится "Trust This Computer" - нажмите "Trust"
4. На компьютере:
   - Windows: кликните на иконку AltServer в трее
   - Mac: кликните на иконку AltServer в меню баре
5. Выберите **"Install AltStore"** → выберите ваш iPhone
6. Введите ваш Apple ID и пароль
   - ⚠️ Используйте обычный Apple ID (не нужен Developer)
   - Данные не сохраняются, используются только для подписи
7. Дождитесь установки (1-2 минуты)

#### Шаг 10: Доверьте разработчику на iPhone

1. На iPhone: **Настройки** → **Основные** → **VPN и управление устройством**
2. Найдите ваш Apple ID в разделе "Корпоративное ПО"
3. Нажмите на него → **"Доверять"**

#### Шаг 11: Установите ваше приложение

**Способ A: Через компьютер (проще)**
1. Откройте AltServer на компьютере
2. Кликните на иконку → **"Sideload .ipa"**
3. Выберите скачанный файл `app.ipa`
4. Выберите ваш iPhone
5. Дождитесь установки

**Способ B: Через iPhone (если есть облако)**
1. Загрузите IPA в облако (Dropbox, Google Drive)
2. Скачайте на iPhone
3. Откройте в приложении **"Files"**
4. Нажмите на IPA → **"Share"** → **"AltStore"**
5. Нажмите **"Install"**

#### Шаг 12: Запустите приложение

1. Найдите иконку **"Somna Secra"** на главном экране
2. Запустите приложение
3. Готово! 🎉

---

### ⚠️ Важно: Обновление каждые 7 дней

Бесплатный Apple ID позволяет подписывать приложения только на 7 дней.

**Как обновить:**
1. Подключите iPhone к компьютеру
2. Откройте AltStore на iPhone
3. Нажмите **"Refresh All"**
4. Или настройте автообновление через WiFi:
   - AltStore → Settings → Enable "Background Refresh"
   - Держите AltServer запущенным на компьютере

---

## Вариант 2: Codemagic + TestFlight (ПЛАТНО, для тестеров)

Этот способ требует Apple Developer аккаунт ($99/год), но позволяет распространять приложение до 10,000 тестеров.

---

### Часть 1: Apple Developer Program

#### Шаг 1: Зарегистрируйтесь в Apple Developer

1. Перейдите на [developer.apple.com](https://developer.apple.com)
2. Нажмите **"Account"**
3. Войдите с вашим Apple ID
4. Нажмите **"Enroll"**
5. Выберите тип аккаунта (Individual или Organization)
6. Оплатите $99/год
7. Дождитесь подтверждения (1-2 дня)

#### Шаг 2: Создайте App ID

1. Зайдите в [developer.apple.com](https://developer.apple.com)
2. **Certificates, Identifiers & Profiles**
3. **Identifiers** → **"+"**
4. Выберите **"App IDs"** → Continue
5. Заполните:
   - Description: `Somna Secra`
   - Bundle ID: `com.somna.app` (или ваш уникальный)
6. Нажмите **"Register"**

#### Шаг 3: Создайте App в App Store Connect

1. Зайдите в [appstoreconnect.apple.com](https://appstoreconnect.apple.com)
2. **My Apps** → **"+"** → **"New App"**
3. Заполните:
   - Platform: iOS
   - Name: `Somna Secra`
   - Primary Language: Russian
   - Bundle ID: выберите созданный ранее
   - SKU: `somna-secra-001`
4. Нажмите **"Create"**

---

### Часть 2: Настройка Codemagic

#### Шаг 4: Создайте App Store Connect API Key

1. В [appstoreconnect.apple.com](https://appstoreconnect.apple.com)
2. **Users and Access** → **Keys** → **App Store Connect API**
3. Нажмите **"+"** для создания ключа
4. Заполните:
   - Name: `Codemagic`
   - Access: **Developer**
5. Нажмите **"Generate"**
6. **Скачайте `.p8` файл** (сохраните безопасно!)
7. Запишите:
   - **Key ID** (например: `ABC123DEF4`)
   - **Issuer ID** (например: `12345678-1234-1234-1234-123456789012`)

#### Шаг 5: Добавьте credentials в Codemagic

1. В Codemagic: **Teams** → **Integrations**
2. **Code signing identities** → **iOS**
3. Нажмите **"Add key"**
4. Загрузите:
   - `.p8` файл
   - Key ID
   - Issuer ID
5. Нажмите **"Save"**

#### Шаг 6: Настройте workflow

1. Откройте ваше приложение в Codemagic
2. **Workflow Editor**
3. **Distribution** → выберите **"App Store Connect"**
4. Включите **"Submit to TestFlight"**
5. Выберите добавленный API key
6. Нажмите **"Save"**

#### Шаг 7: Запустите сборку

1. Нажмите **"Start new build"**
2. Дождитесь завершения (10-15 минут)
3. Приложение автоматически загрузится в TestFlight

---

### Часть 3: Приглашение тестеров

#### Шаг 8: Добавьте тестеров

1. В [appstoreconnect.apple.com](https://appstoreconnect.apple.com)
2. Выберите ваше приложение
3. **TestFlight** → **External Testing**
4. Нажмите **"+"** → **"Add Testers"**
5. Введите email тестеров
6. Или создайте **"Public Link"** для массового приглашения

#### Шаг 9: Тестеры устанавливают приложение

1. Тестер получает email от TestFlight
2. Устанавливает [TestFlight](https://apps.apple.com/app/testflight/id899247664) из App Store
3. Открывает ссылку из email
4. Нажимает **"Install"**
5. Готово! Приложение установлено

---

## Вариант 3: Diawi (Быстрое тестирование)

Для быстрой проверки на нескольких устройствах.

### Шаги:

1. Соберите IPA на Codemagic (как в Варианте 1)
2. Перейдите на [diawi.com](https://www.diawi.com)
3. Загрузите IPA файл
4. Получите ссылку (например: `https://i.diawi.com/ABC123`)
5. Отправьте ссылку тестерам
6. Они открывают в Safari на iPhone → Install
7. Доверяют разработчику в настройках

⚠️ **Ограничения:**
- Работает только с зарегистрированными UDID устройств
- Нужен Apple Developer аккаунт
- До 100 устройств

---

## 🎯 Какой способ выбрать?

| Способ | Стоимость | Сложность | Для кого |
|--------|-----------|-----------|----------|
| **AltStore** | Бесплатно | Средняя | Для себя, личное использование |
| **TestFlight** | $99/год | Средняя | Для команды тестеров (до 10,000) |
| **Diawi** | $99/год | Легкая | Быстрое тестирование на нескольких устройствах |

### Рекомендации:

- 🏠 **Для себя:** AltStore (бесплатно)
- 👥 **Для тестеров:** TestFlight ($99/год)
- ⚡ **Для быстрой проверки:** Diawi ($99/год)
- 🚀 **Для публикации:** App Store ($99/год)

---

## 🆘 Частые проблемы

### AltStore не видит iPhone
- Убедитесь, что iTunes и iCloud установлены (Windows)
- Перезапустите AltServer
- Переподключите iPhone
- Проверьте, что iPhone разблокирован

### "Unable to Install"
- Доверьте разработчику в настройках iPhone
- Проверьте, что не истек 7-дневный срок
- Обновите через AltStore

### Codemagic сборка падает
- Проверьте логи сборки
- Убедитесь, что `codemagic.yaml` корректен
- Проверьте Bundle ID

### TestFlight не показывает приложение
- Дождитесь обработки (может занять до 1 часа)
- Проверьте статус в App Store Connect
- Убедитесь, что тестер добавлен

---

## 📚 Полезные ссылки

- [Codemagic Documentation](https://docs.codemagic.io/)
- [AltStore FAQ](https://altstore.io/faq/)
- [TestFlight Guide](https://developer.apple.com/testflight/)
- [App Store Connect](https://appstoreconnect.apple.com/)
- [Diawi](https://www.diawi.com/)

---

## ✅ Чеклист

### Для AltStore:
- [ ] Проект загружен на GitHub
- [ ] Зарегистрирован на Codemagic
- [ ] IPA файл собран
- [ ] AltServer установлен на компьютер
- [ ] AltStore установлен на iPhone
- [ ] Приложение установлено через AltStore
- [ ] Настроено автообновление

### Для TestFlight:
- [ ] Оплачен Apple Developer ($99/год)
- [ ] Создан App ID
- [ ] Создано приложение в App Store Connect
- [ ] Создан API Key
- [ ] API Key добавлен в Codemagic
- [ ] Сборка загружена в TestFlight
- [ ] Тестеры приглашены
- [ ] Приложение установлено через TestFlight

---

**Готово!** Теперь ваше приложение работает на iPhone! 🎉📱
