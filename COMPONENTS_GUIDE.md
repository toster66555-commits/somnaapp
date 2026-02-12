# 🧩 Разбивка на компоненты во Flutter (как в React)

## ✅ ДА, можно разбивать на компоненты!

Во Flutter компоненты называются **виджеты (Widgets)**. Это точно так же, как компоненты в React!

## 📦 Структура проекта с компонентами

```
lib/
  ├─ main.dart                    # Главный файл (простая версия)
  ├─ main_with_components.dart    # Версия с компонентами
  ├─ second_screen.dart           # Второй экран
  └─ widgets/                     # Папка с компонентами (как components/ в React)
      ├─ counter_display.dart     # Компонент отображения счётчика
      └─ counter_buttons.dart     # Компонент кнопок
```

## 🔄 Сравнение с React

### React:
```jsx
// Компонент без состояния
function CounterDisplay({ counter }) {
  return (
    <div>
      <p>Счётчик: {counter}</p>
    </div>
  );
}

// Использование
<CounterDisplay counter={count} />
```

### Flutter:
```dart
// Компонент без состояния
class CounterDisplay extends StatelessWidget {
  final int counter;
  
  const CounterDisplay({required this.counter});
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Счётчик: $counter'),
      ],
    );
  }
}

// Использование
CounterDisplay(counter: _counter)
```

## 🎯 Два типа компонентов (виджетов)

### 1. StatelessWidget (без состояния)
Как функциональный компонент в React без useState:
```dart
class MyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  
  const MyButton({
    required this.text,
    required this.onPressed,
  });
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
```

### 2. StatefulWidget (с состоянием)
Как компонент с useState в React:
```dart
class Counter extends StatefulWidget {
  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$count'),
        ElevatedButton(
          onPressed: () => setState(() => count++),
          child: Text('Увеличить'),
        ),
      ],
    );
  }
}
```

## 📝 Передача данных (Props)

### Передача значений:
```dart
// Определение компонента
class UserCard extends StatelessWidget {
  final String name;
  final int age;
  
  const UserCard({
    required this.name,
    required this.age,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Text('$name, $age лет'),
    );
  }
}

// Использование
UserCard(name: 'Иван', age: 25)
```

### Передача функций (callbacks):
```dart
// Определение компонента
class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String label;
  
  const CustomButton({
    required this.onTap,
    required this.label,
  });
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      child: Text(label),
    );
  }
}

// Использование
CustomButton(
  label: 'Нажми меня',
  onTap: () {
    print('Кнопка нажата!');
  },
)
```

## 🚀 Как запустить версию с компонентами

```bash
flutter run -t lib/main_with_components.dart
```

Или измените в `lib/main.dart` импорты на компоненты.

## 💡 Когда создавать отдельный компонент?

Создавайте компонент, если:
- ✅ Код повторяется в нескольких местах
- ✅ Логический блок можно переиспользовать
- ✅ Код становится слишком длинным (больше 100 строк)
- ✅ Хотите улучшить читаемость

## 📂 Организация компонентов

### Вариант 1: По типу
```
lib/
  ├─ widgets/
  │   ├─ buttons/
  │   ├─ cards/
  │   └─ inputs/
  └─ screens/
```

### Вариант 2: По функциональности
```
lib/
  ├─ features/
  │   ├─ counter/
  │   │   ├─ counter_screen.dart
  │   │   └─ widgets/
  │   └─ profile/
  │       ├─ profile_screen.dart
  │       └─ widgets/
```

### Вариант 3: Простой (для маленьких проектов)
```
lib/
  ├─ main.dart
  ├─ screens/
  └─ widgets/
```

## 🎨 Примеры переиспользуемых компонентов

### Кнопка с иконкой:
```dart
class IconTextButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onPressed;
  final Color? color;
  
  const IconTextButton({
    required this.icon,
    required this.text,
    required this.onPressed,
    this.color,
  });
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(text),
      style: color != null
        ? ElevatedButton.styleFrom(backgroundColor: color)
        : null,
    );
  }
}
```

### Карточка с заголовком:
```dart
class InfoCard extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;
  
  const InfoCard({
    required this.title,
    required this.content,
    required this.icon,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 48),
            SizedBox(height: 10),
            Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(content),
          ],
        ),
      ),
    );
  }
}
```

## 🔥 Горячие советы

1. **const** - используйте для виджетов, которые не меняются (оптимизация):
   ```dart
   const Text('Привет') // ✅ Хорошо
   Text('Привет')       // ⚠️ Работает, но медленнее
   ```

2. **Именование** - начинайте с большой буквы:
   ```dart
   class MyButton extends StatelessWidget {} // ✅
   class myButton extends StatelessWidget {} // ❌
   ```

3. **Один файл = один компонент** (для больших компонентов)

4. **Маленькие компоненты** можно держать в одном файле:
   ```dart
   // В одном файле
   class MainScreen extends StatelessWidget {}
   class _HeaderWidget extends StatelessWidget {}
   class _FooterWidget extends StatelessWidget {}
   ```

## 📚 Что дальше?

- Изучите **Provider** или **Riverpod** для управления состоянием (как Redux/Context в React)
- Попробуйте **GetX** для навигации и состояния
- Изучите **Bloc** для сложных приложений

## 🎉 Итог

Flutter работает **точно так же**, как React с компонентами! Просто вместо JSX используется Dart, а вместо `<div>` - виджеты типа `Container`, `Column`, `Row`.

Удачи! 🚀
