import 'package:flutter/material.dart';
import 'second_screen.dart';
import 'widgets/counter_display.dart';
import 'widgets/counter_buttons.dart';

// 🚀 ПРИМЕР С РАЗБИВКОЙ НА КОМПОНЕНТЫ (КАК В REACT!)
// Запустите этот файл вместо main.dart:
// flutter run -t lib/main_with_components.dart

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter с компонентами',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

// 🏠 ГЛАВНЫЙ ЭКРАН (теперь использует компоненты)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() => _counter++);
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  void _resetCounter() {
    setState(() => _counter = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главный экран (с компонентами)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🔢 КОМПОНЕНТ ОТОБРАЖЕНИЯ СЧЁТЧИКА
            // Передаём значение через props (как в React)
            CounterDisplay(counter: _counter),

            const SizedBox(height: 40),

            // 🎛️ КОМПОНЕНТ КНОПОК
            // Передаём функции через props (как в React)
            CounterButtons(
              onIncrement: _incrementCounter,
              onDecrement: _decrementCounter,
              onReset: _resetCounter,
            ),

            const SizedBox(height: 60),

            // 🚪 Кнопка перехода
            OutlinedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SecondScreen()),
                );
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Перейти на второй экран'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Увеличить',
        child: const Icon(Icons.add),
      ),
    );
  }
}
