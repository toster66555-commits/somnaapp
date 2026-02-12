import 'package:flutter/material.dart';

// 🔢 КОМПОНЕНТ ОТОБРАЖЕНИЯ СЧЁТЧИКА
// Это как отдельный компонент в React!
// StatelessWidget = компонент без состояния (просто показывает данные)

class CounterDisplay extends StatelessWidget {
  final int counter; // Получаем значение счётчика через props

  const CounterDisplay({
    super.key,
    required this.counter, // required = обязательный параметр
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 📝 Описание
        const Text(
          'Вы нажали кнопку столько раз:',
          style: TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 20),

        // 🔢 Большая цифра
        Text(
          '$counter',
          style: const TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }
}
