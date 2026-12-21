import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Colores del diseño "Agregar productos" (Figma, nodo 19432:18569).
abstract final class _AppColors {
  static const surface0 = Color(0xFFFFFFFF);
  static const surface1 = Color(0xFFF8FAFC);
  static const tonal = Color(0x08001A33);
  static const decorationFill7 = Color(0xFF5A677C);
  static const decorationSurface7 = Color(0xFFF0F2F4);
  static const brand = Color(0xFF0051FF);
  static const textPrimary = Color(0xFF313A45);
  static const textSecondary = Color(0xFF4B5561);
  static const textTertiary = Color(0xFF68707D);
  static const textInverse = Color(0xFFFFFFFF);
  static const borderSubtle = Color(0xFFE9ECF1);
  static const borderDefault = Color(0xFFD2D6DD);
}

/// Estilos de texto del diseño (tamaño / interlineado / tracking).
abstract final class _AppText {
  static const titleL = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w600,
    height: 28 / 19,
    letterSpacing: -0.3,
    color: _AppColors.textPrimary,
  );
  static const titleS = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 20 / 15,
    letterSpacing: -0.1,
  );
  static const bodyM = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    height: 20 / 15,
    letterSpacing: -0.1,
    color: _AppColors.textPrimary,
  );
  static const labelL = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 20 / 15,
    letterSpacing: -0.1,
    color: _AppColors.textPrimary,
  );
  static const labelM = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 16 / 13,
    color: _AppColors.textPrimary,
  );
  static const labelS = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 16 / 11,
    letterSpacing: 0.5,
    color: _AppColors.textSecondary,
  );
}

abstract final class _Icons {
  static const close = 'assets/icons/close.svg';
  static const search = 'assets/icons/search.svg';
  static const barcodeScan = 'assets/icons/barcode_scan_alt.svg';
  static const bolt = 'assets/icons/bolt_fill.svg';
  static const toneWarning = 'assets/icons/tone_warning.svg';
  static const insetDivider = 'assets/icons/inset_divider.svg';
  static const addersLight = 'assets/icons/adders_light.svg';
  static const addersLightAdd = 'assets/icons/adders_light_add.svg';
  static const dotsHorizontal = 'assets/icons/dots_horizontal.svg';
}

class Product {
  const Product({
    required this.id,
    required this.code,
    this.name,
    this.price,
    required this.stockLabel,
  });

  final int id;
  final String code;
  final String? name;
  final double? price;
  final String stockLabel;
}

/// Datos de ejemplo tomados del diseño.
const _sampleProducts = [
  Product(
    id: 1,
    code: '1347',
    name: 'Chocolate Cupcake',
    price: 300,
    stockLabel: 'Stock: 8',
  ),
  Product(
    id: 2,
    code: '1347',
    name: 'Chocolate Cupcake',
    price: 300,
    stockLabel: 'Stock: 8',
  ),
  Product(
    id: 3,
    code: '1347',
    name: 'Chocolate Cupcake',
    price: 300,
    stockLabel: 'Kilogramos: 8',
  ),
  Product(
    id: 4,
    code: '1347',
    name: 'Chocolate Cupcake',
    price: 300,
    stockLabel: 'Metros: 8',
  ),
  Product(
    id: 5,
    code: '1347',
    name: 'Chocolate Cupcake',
    price: 300,
    stockLabel: '3 variantes con stock: 8',
  ),
  Product(
    id: 6,
    code: '1347',
    name: 'Chocolate Cupcake',
    price: 300,
    stockLabel: 'Stock: 8',
  ),
  Product(
    id: 7,
    code: '1347',
    name: 'Chocolate Cupcake',
    price: 300,
    stockLabel: 'Stock: 8',
  ),
  Product(
    id: 8,
    code: '1347',
    name: 'Chocolate Cupcake',
    price: 300,
    stockLabel: 'Stock: 8',
  ),
  Product(id: 9, code: '', stockLabel: 'Stock: 8'),
];

String _formatMoney(double value) {
  final fixed = value.toStringAsFixed(2);
  final parts = fixed.split('.');
  final digits = parts[0];
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return '\$${buffer.toString()}.${parts[1]}';
}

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
    for (final product in _sampleProducts) {
      total += (product.price ?? 0) * (_quantities[product.id] ?? 0);
    }
    return total;
  }

  List<Product> get _visibleProducts {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _sampleProducts;
    return _sampleProducts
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
      backgroundColor: _AppColors.surface0,
      body: SafeArea(
        child: Column(
          children: [
            _SheetHeader(title: 'Agregar productos', onClose: onClose),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: _SearchPill(
                      controller: _searchController,
                      onChanged: (value) => setState(() => _query = value),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const _IconSlot(child: _SvgIcon(_Icons.bolt, size: 24)),
                  const SizedBox(width: 6),
                  const _IconSlot(child: _BadgeMultiplier()),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  for (final product in products)
                    _ProductRow(
                      product: product,
                      quantity: _quantities[product.id] ?? 0,
                      onTap: () => _addProduct(product),
                    ),
                  const _AddProductRow(),
                ],
              ),
            ),
            _CartFooter(total: _total, onMore: () {}, onCharge: () {}),
          ],
        ),
      ),
    );
  }
}

class _SvgIcon extends StatelessWidget {
  const _SvgIcon(this.asset, {required this.size});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(asset, width: size, height: size);
  }
}

/// Encabezado del sheet: título a la izquierda y botón de cerrar.
class _SheetHeader extends StatelessWidget {
  const _SheetHeader({required this.title, required this.onClose});

  final String title;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Text(title, style: _AppText.titleL),
            ),
          ),
          const SizedBox(width: 8),
          _RoundIconButton(
            asset: _Icons.close,
            background: _AppColors.tonal,
            tooltip: 'Cerrar',
            onPressed: onClose,
          ),
        ],
      ),
    );
  }
}

/// Button / Small, solo icono (40×40, píldora).
class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.asset,
    required this.tooltip,
    required this.onPressed,
    this.background = Colors.transparent,
  });

  final String asset;
  final String tooltip;
  final VoidCallback onPressed;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: background,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: _SvgIcon(asset, size: 20),
          ),
        ),
      ),
    );
  }
}

class _SearchPill extends StatelessWidget {
  const _SearchPill({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: _AppColors.surface1,
        border: Border.all(color: _AppColors.borderSubtle),
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  const _SvgIcon(_Icons.search, size: 20),
                  const SizedBox(width: 14),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onChanged: onChanged,
                      style: _AppText.bodyM,
                      cursorColor: _AppColors.brand,
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                        ),
                        hintText: 'Buscar productos',
                        hintStyle: _AppText.bodyM.copyWith(
                          color: _AppColors.textTertiary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          _RoundIconButton(
            asset: _Icons.barcodeScan,
            tooltip: 'Escanear código de barras',
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

/// Contenedor con 8 px de padding para los iconos junto al buscador.
class _IconSlot extends StatelessWidget {
  const _IconSlot({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(8), child: child);
  }
}

class _BadgeMultiplier extends StatelessWidget {
  const _BadgeMultiplier();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: Center(
        child: Container(
          height: 19,
          margin: const EdgeInsets.symmetric(horizontal: 1),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
          decoration: BoxDecoration(
            border: Border.all(color: _AppColors.textSecondary, width: 1.5),
            borderRadius: BorderRadius.circular(3),
          ),
          alignment: Alignment.center,
          child: const Text('1X', style: _AppText.labelS),
        ),
      ),
    );
  }
}

/// Avatar Display cuadrado de 46: texto sobre relleno o icono sobre superficie.
class _AvatarSquare extends StatelessWidget {
  const _AvatarSquare({this.text, this.iconAsset, this.selectedCount = 0});

  final String? text;
  final String? iconAsset;
  final int selectedCount;

  @override
  Widget build(BuildContext context) {
    final isIcon = iconAsset != null;
    return SizedBox.square(
      dimension: 46,
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: isIcon
                    ? _AppColors.decorationSurface7
                    : _AppColors.decorationFill7,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Center(
                child: isIcon
                    ? _SvgIcon(iconAsset!, size: 22)
                    : Opacity(
                        opacity: 0.9,
                        child: Text(
                          text ?? '',
                          textAlign: TextAlign.center,
                          style: _AppText.titleS.copyWith(
                            color: _AppColors.textInverse,
                          ),
                        ),
                      ),
              ),
            ),
          ),
          if (selectedCount > 0)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                constraints: const BoxConstraints(minWidth: 24, maxWidth: 30),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: _AppColors.brand,
                  border: Border.all(color: _AppColors.surface0),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$selectedCount',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: _AppText.labelM.copyWith(
                    color: _AppColors.textInverse,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Badge status (Neutral, Filled) con marcador de stock.
class _StockBadge extends StatelessWidget {
  const _StockBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: _AppColors.surface1,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _SvgIcon(_Icons.toneWarning, size: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            child: Text(label, style: _AppText.labelM),
          ),
        ],
      ),
    );
  }
}

/// Fila de producto (table items · Mobile / Item preview).
class _ProductRow extends StatelessWidget {
  const _ProductRow({
    required this.product,
    required this.quantity,
    required this.onTap,
  });

  final Product product;
  final int quantity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasDetails = product.name != null;
    return Material(
      color: _AppColors.surface0,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, top: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _AvatarSquare(
                text: hasDetails ? product.code : null,
                iconAsset: hasDetails ? null : _Icons.addersLight,
                selectedCount: quantity,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 20, bottom: 12),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 46),
                        child: Row(
                          children: [
                            Expanded(
                              child: hasDetails
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          product.name!,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: _AppText.labelL,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          _formatMoney(product.price ?? 0),
                                          style: _AppText.bodyM,
                                        ),
                                      ],
                                    )
                                  : const SizedBox.shrink(),
                            ),
                            const SizedBox(width: 8),
                            _StockBadge(label: product.stockLabel),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: SvgPicture.asset(
                        _Icons.insetDivider,
                        height: 1,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddProductRow extends StatelessWidget {
  const _AddProductRow();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _AppColors.surface0,
      child: InkWell(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: _AppColors.borderSubtle)),
          ),
          child: const Row(
            children: [
              _AvatarSquare(iconAsset: _Icons.addersLightAdd),
              SizedBox(width: 16),
              Expanded(child: Text('Añadir producto', style: _AppText.labelL)),
            ],
          ),
        ),
      ),
    );
  }
}

/// cart-footer: botón «…» con borde y botón principal «Cobrar».
class _CartFooter extends StatelessWidget {
  const _CartFooter({
    required this.total,
    required this.onMore,
    required this.onCharge,
  });

  final double total;
  final VoidCallback onMore;
  final VoidCallback onCharge;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: const BoxDecoration(
        color: _AppColors.surface0,
        border: Border(top: BorderSide(color: _AppColors.borderDefault)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Tooltip(
                message: 'Más acciones',
                child: Material(
                  color: _AppColors.surface0,
                  shape: const CircleBorder(
                    side: BorderSide(color: _AppColors.borderDefault),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onMore,
                    child: const Padding(
                      padding: EdgeInsets.all(11),
                      child: _SvgIcon(_Icons.dotsHorizontal, size: 22),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Material(
              color: _AppColors.brand,
              borderRadius: BorderRadius.circular(22),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onCharge,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    child: Center(
                      child: Text(
                        'Cobrar: ${_formatMoney(total)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: _AppText.labelL.copyWith(
                          color: _AppColors.textInverse,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
