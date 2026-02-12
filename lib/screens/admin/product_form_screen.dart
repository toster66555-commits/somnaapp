import 'package:flutter/material.dart';

import '../../models/product.dart';
import '../../services/product_service.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key, this.product});

  final Product? product;

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final ProductService _productService = ProductService();

  late TextEditingController _titleController;
  late TextEditingController _priceController;
  late TextEditingController _shortDescController;
  late TextEditingController _volumeController;
  late TextEditingController _detailsController;
  late TextEditingController _featuresController;
  late TextEditingController _manufacturerController;
  late TextEditingController _suitableForController;
  late TextEditingController _effectsController;

  IconData _selectedIcon = Icons.spa_outlined;

  final List<IconData> _availableIcons = [
    Icons.spa_outlined,
    Icons.biotech_outlined,
    Icons.water_drop_outlined,
    Icons.local_florist_outlined,
    Icons.eco_outlined,
    Icons.face_outlined,
    Icons.favorite_border,
    Icons.star_border,
  ];

  @override
  void initState() {
    super.initState();
    final product = widget.product;
    
    _titleController = TextEditingController(text: product?.title ?? '');
    _priceController = TextEditingController(text: product?.price.toString() ?? '');
    _shortDescController = TextEditingController(text: product?.shortDescription ?? '');
    _volumeController = TextEditingController(text: product?.volume ?? '');
    _detailsController = TextEditingController(text: product?.details ?? '');
    _featuresController = TextEditingController(
      text: product?.features.join('\n') ?? '',
    );
    _manufacturerController = TextEditingController(text: product?.manufacturer ?? '');
    _suitableForController = TextEditingController(text: product?.suitableFor ?? '');
    _effectsController = TextEditingController(
      text: product?.effects.join('\n') ?? '',
    );
    
    if (product != null) {
      _selectedIcon = product.icon;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _shortDescController.dispose();
    _volumeController.dispose();
    _detailsController.dispose();
    _featuresController.dispose();
    _manufacturerController.dispose();
    _suitableForController.dispose();
    _effectsController.dispose();
    super.dispose();
  }

  Future<void> _saveProduct() async {
    if (_formKey.currentState!.validate()) {
      final product = Product(
        id: widget.product?.id ?? 'prod_${DateTime.now().millisecondsSinceEpoch}',
        title: _titleController.text,
        price: int.parse(_priceController.text),
        shortDescription: _shortDescController.text,
        volume: _volumeController.text,
        details: _detailsController.text,
        features: _featuresController.text
            .split('\n')
            .where((line) => line.trim().isNotEmpty)
            .toList(),
        manufacturer: _manufacturerController.text,
        suitableFor: _suitableForController.text,
        effects: _effectsController.text
            .split('\n')
            .where((line) => line.trim().isNotEmpty)
            .toList(),
        icon: _selectedIcon,
      );

      if (widget.product == null) {
        await _productService.addProduct(product);
      } else {
        await _productService.updateProduct(product);
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.product == null
                ? 'Товар добавлен'
                : 'Товар обновлён'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? 'Новый товар' : 'Редактировать товар'),
        backgroundColor: const Color(0xFF01287D),
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Название',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Введите название' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Цена (₽)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value?.isEmpty ?? true) return 'Введите цену';
                if (int.tryParse(value!) == null) return 'Введите число';
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _shortDescController,
              decoration: const InputDecoration(
                labelText: 'Краткое описание',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Введите описание' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _volumeController,
              decoration: const InputDecoration(
                labelText: 'Объём',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Введите объём' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _detailsController,
              decoration: const InputDecoration(
                labelText: 'Подробное описание',
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Введите подробное описание' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _featuresController,
              decoration: const InputDecoration(
                labelText: 'Особенности (каждая с новой строки)',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _manufacturerController,
              decoration: const InputDecoration(
                labelText: 'Производитель',
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Введите производителя' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _suitableForController,
              decoration: const InputDecoration(
                labelText: 'Для кого подходит',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _effectsController,
              decoration: const InputDecoration(
                labelText: 'Эффекты (каждый с новой строки)',
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 16),
            const Text(
              'Выберите иконку:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _availableIcons.map((icon) {
                final isSelected = icon == _selectedIcon;
                return InkWell(
                  onTap: () => setState(() => _selectedIcon = icon),
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF01287D)
                          : const Color(0xFF01287D).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected ? const Color(0xFF01287D) : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      icon,
                      color: isSelected ? Colors.white : const Color(0xFF01287D),
                      size: 30,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveProduct,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF01287D),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                widget.product == null ? 'Добавить товар' : 'Сохранить изменения',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
