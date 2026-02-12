import 'package:flutter/material.dart';

import '../app/theme.dart';
import '../models/product.dart';
import '../services/cart_service.dart';
import '../services/favorites_service.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.onFavoriteChanged,
  });

  final Product product;
  final VoidCallback? onFavoriteChanged;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  final CartService _cartService = CartService();
  final FavoritesService _favoritesService = FavoritesService();
  
  bool _isFavorite = false;
  bool _isAddingToCart = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    final isFavorite = await _favoritesService.isFavorite(widget.product.id);
    setState(() => _isFavorite = isFavorite);
  }

  Future<void> _toggleFavorite() async {
    if (_isFavorite) {
      await _favoritesService.removeFromFavorites(widget.product.id);
    } else {
      await _favoritesService.addToFavorites(widget.product.id);
    }
    setState(() => _isFavorite = !_isFavorite);
    widget.onFavoriteChanged?.call();
  }

  Future<void> _addToCart() async {
    setState(() => _isAddingToCart = true);
    await _cartService.addToCart(widget.product);
    setState(() => _isAddingToCart = false);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.product.title} добавлен в корзину'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: brandGray),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CircleAvatar(
                  radius: 22,
                  backgroundColor: brandGray.withValues(alpha: 0.45),
                  child: Icon(widget.product.icon, color: brandBlue),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.product.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: brandBlue,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? Colors.red : Colors.grey,
                  ),
                  onPressed: _toggleFavorite,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              '${widget.product.price} ₽',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: brandBlue,
              ),
            ),
            const SizedBox(height: 8),
            Text(widget.product.shortDescription),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                Chip(label: Text('Объем: ${widget.product.volume}')),
                Chip(label: Text('Производитель: ${widget.product.manufacturer}')),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: brandBlue),
                    onPressed: _isAddingToCart ? null : _addToCart,
                    child: _isAddingToCart
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('В корзину'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _showDetails(context),
                    child: const Text('Подробнее'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDetails(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  widget.product.title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: brandBlue,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(widget.product.details),
                const SizedBox(height: 12),
                const Text('Особенности состава:'),
                const SizedBox(height: 8),
                for (final String feature in widget.product.features)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text('• $feature'),
                  ),
                if (widget.product.effects.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 12),
                  const Text('Основные эффекты:'),
                  const SizedBox(height: 8),
                  for (final String effect in widget.product.effects)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text('• $effect'),
                    ),
                ],
                const SizedBox(height: 12),
                Text('КОМУ ПОДХОДИТ: ${widget.product.suitableFor}'),
              ],
            ),
          ),
        );
      },
    );
  }
}
