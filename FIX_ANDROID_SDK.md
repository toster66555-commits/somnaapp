# 🔧 Исправление ошибки Android SDK

## Ошибка
```
Android sdkmanager not found. Update to the latest Android SDK 
and ensure that the cmdline-tools are installed to resolve this.
```

## ✅ Решение 1: Через Android Studio (РЕКОМЕНДУЕТСЯ)

1. **Откройте Android Studio**

2. **Откройте SDK Manager:**
   - Главный экран → **More Actions** (⋮) → **SDK Manager**
   - ИЛИ: Tools → SDK Manager (если проект открыт)

3. **Установите Command-line Tools:**
   - Перейдите на вкладку **SDK Tools**
   - Поставьте галочку: ✅ **Android SDK Command-line Tools (latest)**
   - Поставьте галочку: ✅ **Android SDK Build-Tools**
   - Поставьте галочку: ✅ **Android SDK Platform-Tools**
   - Нажмите **Apply** → **OK**

4. **Примите лицензии:**
   ```bash
   flutter doctor --android-licenses
   ```
   Нажимайте `y` для всех лицензий

5. **Проверьте:**
   ```bash
   flutter doctor
   ```

## ✅ Решение 2: Вручную (если Android Studio не помогла)

### Шаг 1: Найдите путь к Android SDK

```bash
echo %ANDROID_HOME%
```

Обычно это:
- `C:\Users\ВашеИмя\AppData\Local\Android\Sdk`
- `C:\Android\Sdk`

### Шаг 2: Скачайте Command Line Tools

1. Перейдите: https://developer.android.com/studio#command-line-tools-only
2. Скачайте **commandlinetools-win-XXXXX_latest.zip**
3. Распакуйте архив

### Шаг 3: Установите в правильную папку

Переместите содержимое в:
```
%ANDROID_HOME%\cmdline-tools\latest\
```

Структура должна быть:
```
Android\Sdk\
  └─ cmdline-tools\
      └─ latest\
          ├─ bin\
          ├─ lib\
          └─ ...
```

### Шаг 4: Проверьте переменные окружения

1. Откройте **Панель управления** → **Система** → **Дополнительные параметры системы**
2. **Переменные среды**
3. Проверьте/добавьте:

**ANDROID_HOME:**
```
C:\Users\ВашеИмя\AppData\Local\Android\Sdk
```

**Path (добавьте):**
```
%ANDROID_HOME%\cmdline-tools\latest\bin
%ANDROID_HOME%\platform-tools
%ANDROID_HOME%\emulator
```

### Шаг 5: Перезапустите терминал и проверьте

```bash
flutter doctor --android-licenses
flutter doctor
```

## 🎯 Быстрая проверка

После установки выполните:

```bash
# Проверка Flutter
flutter doctor -v

# Проверка устройств
flutter devices

# Запуск приложения
flutter run
```

## 🐛 Если всё ещё не работает

### Вариант А: Переустановите Android Studio
1. Удалите Android Studio
2. Удалите папку `C:\Users\ВашеИмя\AppData\Local\Android`
3. Установите заново: https://developer.android.com/studio
4. При установке выберите **Standard Installation**

### Вариант Б: Укажите путь вручную

```bash
flutter config --android-sdk "C:\Users\ВашеИмя\AppData\Local\Android\Sdk"
```

### Вариант В: Проверьте версию Java

```bash
java -version
```

Должна быть Java 11 или выше. Если нет:
- Android Studio включает свою Java
- Или скачайте: https://adoptium.net/

## 📱 После исправления

1. Подключите Android телефон
2. Включите отладку по USB
3. Выполните:
   ```bash
   flutter devices
   flutter run
   ```

## ✅ Готово!

Теперь всё должно работать!
