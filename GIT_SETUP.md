# 🚀 Подключение к GitHub

Проект готов к загрузке на GitHub! Выполните следующие шаги:

## Шаг 1: Создайте репозиторий на GitHub

1. Зайдите на [github.com](https://github.com)
2. Нажмите **"New repository"** (зеленая кнопка справа)
3. Заполните:
   - **Repository name:** `somnaapp` (или любое другое имя)
   - **Description:** `Flutter e-commerce app with admin panel`
   - **Visibility:** Public или Private (на ваш выбор)
   - ⚠️ **НЕ** ставьте галочки на "Add README" или "Add .gitignore"
4. Нажмите **"Create repository"**

## Шаг 2: Подключите локальный репозиторий

После создания репозитория GitHub покажет инструкции. Выполните в терминале:

```bash
# Замените YOUR_USERNAME на ваш GitHub username
git remote add origin https://github.com/YOUR_USERNAME/somnaapp.git

# Переименуйте ветку в main (если нужно)
git branch -M main

# Загрузите код
git push -u origin main
```

### Пример:
Если ваш username `john123`, команда будет:
```bash
git remote add origin https://github.com/john123/somnaapp.git
git branch -M main
git push -u origin main
```

## Шаг 3: Введите учетные данные

При первой загрузке GitHub попросит авторизацию:

### Вариант A: Personal Access Token (рекомендуется)

1. Зайдите в GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Нажмите **"Generate new token"** → **"Generate new token (classic)"**
3. Заполните:
   - Note: `Somna App`
   - Expiration: `90 days` (или больше)
   - Scopes: поставьте галочку на **`repo`**
4. Нажмите **"Generate token"**
5. **Скопируйте токен** (он больше не покажется!)
6. При запросе пароля вставьте токен вместо пароля

### Вариант B: GitHub Desktop

1. Скачайте [GitHub Desktop](https://desktop.github.com/)
2. Войдите в свой аккаунт
3. File → Add Local Repository → выберите папку проекта
4. Publish repository

## Шаг 4: Проверьте загрузку

1. Обновите страницу репозитория на GitHub
2. Вы должны увидеть все файлы проекта
3. README.md будет отображаться на главной странице

## ✅ Готово!

Теперь ваш проект на GitHub и готов для:
- ✅ Сборки на Codemagic
- ✅ Совместной работы
- ✅ Версионирования
- ✅ CI/CD

## 📝 Полезные команды Git

```bash
# Проверить статус
git status

# Добавить изменения
git add .

# Создать коммит
git commit -m "Описание изменений"

# Загрузить на GitHub
git push

# Скачать изменения
git pull

# Посмотреть историю
git log --oneline

# Создать новую ветку
git checkout -b feature-name

# Переключиться на ветку
git checkout main
```

## 🔄 Обновление кода на GitHub

После внесения изменений в проект:

```bash
git add .
git commit -m "Описание изменений"
git push
```

## 🆘 Проблемы?

### "Permission denied"
- Используйте Personal Access Token вместо пароля
- Или настройте SSH ключи

### "Repository not found"
- Проверьте правильность URL
- Убедитесь, что репозиторий создан на GitHub

### "Failed to push"
- Сначала выполните `git pull`
- Затем `git push`

---

## 🎯 Следующие шаги

После загрузки на GitHub:

1. **Настройте Codemagic** для iOS сборки
   - См. [IOS_ONLINE_BUILD.md](IOS_ONLINE_BUILD.md)

2. **Пригласите команду**
   - Settings → Collaborators → Add people

3. **Настройте защиту веток**
   - Settings → Branches → Add rule

4. **Добавьте бейджи в README**
   - Build status
   - Version
   - License

---

## 📊 Текущий статус

✅ Git инициализирован
✅ Первый коммит создан (169 файлов)
✅ Готов к загрузке на GitHub

**Коммит:** `Initial commit: Somna Secra e-commerce app with admin panel, cart, favorites, and checkout`

**Файлы включены:**
- Весь исходный код (lib/)
- Конфигурация для всех платформ (android/, ios/, web/, windows/, linux/, macos/)
- Документация (README.md, FEATURES.md, и др.)
- Конфигурация Codemagic (codemagic.yaml)
- Зависимости (pubspec.yaml)

---

**Готово к загрузке!** 🚀
