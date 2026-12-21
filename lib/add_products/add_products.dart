import 'package:material_ui/material_ui.dart';

import '../ui/ui.dart';
import 'data/sample_products.dart';
import 'models/product.dart';
import 'widgets/product_row.dart';

/// Pantalla «Agregar productos» (Figma, nodo 19432:18569).
class AddProducts extends StatefulWidget {
  const new({super.key});

  @override
  State<AddProducts> createState() => _AddProductsState();
}

class _AddProductsState extends State<AddProducts> {
  final _searchController = TextEditingController();
  final Map<int, int> _quantities = {2: 1};
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void onClose() {
    Navigator.maybePop(context);
  }

  void _addProduct(Product product) {
    setState(() {
      _quantities.update(product.id, (q) => q + 1, ifAbsent: () => 1);
    });
  }

  double get _total {
    var total = 0.0;
    for (final product in sampleProducts) {
      total += (product.price ?? 0) * (_quantities[product.id] ?? 0);
    }
    return total;
  }

  List<Product> get _visibleProducts {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return sampleProducts;
    return sampleProducts
        .where(
          (p) =>
              (p.name ?? '').toLowerCase().contains(q) ||
              p.code.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final products = _visibleProducts;
    return Scaffold(
      backgroundColor: AppColors.surface0,
      body: SafeArea(
        child: Column(
          children: [
            SheetHeader(title: 'Agregar productos', onClose: onClose),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: SearchPill(
                      controller: _searchController,
                      hintText: 'Buscar productos',
                      onChanged: (value) => setState(() => _query = value),
                      onScan: () {},
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: SvgIcon(AppIcons.bolt, size: 24),
                  ),
                  const SizedBox(width: 6),
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: MultiplierBadge(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  for (final product in products)
                    ProductRow(
                      product: product,
                      quantity: _quantities[product.id] ?? 0,
                      onTap: () => _addProduct(product),
                    ),
                  AddItemRow(label: 'Añadir producto', onTap: () {}),
                ],
              ),
            ),
            CartFooter(
              primaryLabel: 'Cobrar: ${formatMoney(_total)}',
              onPrimary: () {},
              onMore: () {},
            ),
          ],
        ),
      ),
    );
  }
}
