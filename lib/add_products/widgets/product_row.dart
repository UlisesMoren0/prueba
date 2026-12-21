import 'package:material_ui/material_ui.dart';

import '../../ui/ui.dart';
import '../models/product.dart';

/// Fila de un producto: avatar con su código, nombre, precio y stock.
class ProductRow extends StatelessWidget {
  const ProductRow({
    super.key,
    required this.product,
    this.quantity = 0,
    this.onTap,
  });

  final Product product;
  final int quantity;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hasDetails = product.name != null;
    return AppListRow(
      leading: hasDetails
          ? AvatarSquare.text(product.code, count: quantity)
          : AvatarSquare.icon(AppIcons.addersLight, count: quantity),
      title: product.name,
      subtitle: product.price != null ? formatMoney(product.price!) : null,
      trailing: StatusBadge(label: product.stockLabel),
      onTap: onTap,
    );
  }
}
