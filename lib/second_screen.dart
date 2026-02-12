import 'package:flutter/material.dart';

// 📄 ВТОРОЙ ЭКРАН - с формой ввода
class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  // 🎮 Контроллер для текстового поля (управляет вводом)
  final TextEditingController _textController = TextEditingController();

  // 💬 Текст, который будем показывать
  String _displayText = 'Введите что-нибудь';

  // 🎨 Выбранный цвет
  Color _selectedColor = Colors.blue;

  // ✏️ Обновить текст из поля ввода
  void _updateText() {
    setState(() {
      if (_textController.text.isNotEmpty) {
        _displayText = _textController.text; // Берём текст из поля
      } else {
        _displayText = 'Введите что-нибудь';
      }
    });
  }

  // 🎨 Изменить цвет текста
  void _changeColor(Color color) {
    setState(() {
      _selectedColor = color;
    });
  }

  @override
  void dispose() {
    // ⚠️ ВАЖНО! Освобождаем память (как useEffect cleanup в React)
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 📱 Верхняя панель
      appBar: AppBar(
        title: const Text('Второй экран'),
        backgroundColor: Colors.purple,
      ),

      // 📜 Прокручиваемое содержимое
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 🃏 Карточка с информацией
            Card(
              elevation: 4, // Тень
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // 💡 Иконка
                    const Icon(
                      Icons.info_outline,
                      size: 48,
                      color: Colors.purple,
                    ),
                    const SizedBox(height: 10),

                    // 📝 Заголовок
                    const Text(
                      'Это пример работы с формами',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // 💬 Текст, который вводит пользователь
                    Text(
                      _displayText,
                      style: TextStyle(
                        fontSize: 24,
                        color: _selectedColor, // Цвет меняется
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // ✏️ ТЕКСТОВОЕ ПОЛЕ (как <input> в HTML)
            TextField(
              controller: _textController, // Контроллер управляет полем
              decoration: InputDecoration(
                labelText: 'Введите текст',
                hintText: 'Например: Привет, Flutter!',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.edit),
              ),
              // Обновляем текст при каждом изменении
              onChanged: (value) => _updateText(),
            ),
            const SizedBox(height: 20),

            // ✅ Кнопка обновления
            ElevatedButton.icon(
              onPressed: _updateText,
              icon: const Icon(Icons.check),
              label: const Text('Обновить текст'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(15),
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 30),

            // 🎨 Заголовок выбора цвета
            const Text(
              'Выберите цвет текста:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // 🎨 Кнопки выбора цвета
            Wrap(
              // Wrap = автоматический перенос на новую строку
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                _buildColorButton(Colors.blue, 'Синий'),
                _buildColorButton(Colors.red, 'Красный'),
                _buildColorButton(Colors.green, 'Зелёный'),
                _buildColorButton(Colors.orange, 'Оранжевый'),
                _buildColorButton(Colors.purple, 'Фиолетовый'),
              ],
            ),
            const SizedBox(height: 40),

            // ⬅️ Кнопка возврата назад
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pop(context); // Возвращаемся на предыдущий экран
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Вернуться назад'),
            ),
          ],
        ),
      ),
    );
  }

  // 🎨 ВСПОМОГАТЕЛЬНЫЙ МЕТОД - создаёт кнопку выбора цвета
  // Это как отдельный компонент в React!
  Widget _buildColorButton(Color color, String label) {
    bool isSelected = _selectedColor == color; // Проверяем, выбран ли этот цвет

    return ElevatedButton(
      onPressed: () => _changeColor(color),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        // Если выбран - добавляем жирную рамку
        side: isSelected
            ? const BorderSide(color: Colors.black, width: 3)
            : null,
      ),
      child: Text(label),
    );
  }
}
