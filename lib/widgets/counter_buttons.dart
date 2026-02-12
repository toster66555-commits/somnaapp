import 'package:flutter/material.dart';

// 🎛️ КОМПОНЕНТ КНОПОК УПРАВЛЕНИЯ СЧЁТЧИКОМ
// Принимает функции через props (как в React)

class CounterButtons extends StatelessWidget {
  final VoidCallback onIncrement; // Функция увеличения
  final VoidCallback onDecrement; // Функция уменьшения
  final VoidCallback onReset; // Функция сброса

  const CounterButtons({
    super.key,
    required this.onIncrement,
    required this.onDecrement,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // ➖ Кнопка "Минус"
        ElevatedButton.icon(
          onPressed: onDecrement, // Вызываем функцию из props
          icon: const Icon(Icons.remove),
          label: const Text('Минус'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
        ),
        const SizedBox(width: 10),

        // 🔄 Кнопка "Сброс"
        ElevatedButton.icon(
          onPressed: onReset,
          icon: const Icon(Icons.refresh),
          label: const Text('Сброс'),
        ),
        const SizedBox(width: 10),

        // ➕ Кнопка "Плюс"
        ElevatedButton.icon(
          onPressed: onIncrement,
          icon: const Icon(Icons.add),
          label: const Text('Плюс'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
