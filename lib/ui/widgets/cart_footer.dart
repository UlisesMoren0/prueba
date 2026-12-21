import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_icons.dart';
import 'buttons.dart';

/// cart-footer: botón «…» (más acciones) y botón principal.
class CartFooter extends StatelessWidget {
  const CartFooter({
    super.key,
    required this.primaryLabel,
    required this.onPrimary,
    this.onMore,
  });

  final String primaryLabel;
  final VoidCallback? onPrimary;
  final VoidCallback? onMore;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: const BoxDecoration(
        color: AppColors.surface0,
        border: Border(top: BorderSide(color: AppColors.borderDefault)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: AppOutlinedIconButton(
                icon: AppIcons.dotsHorizontal,
                tooltip: 'Más acciones',
                onPressed: onMore,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: AppPrimaryButton(label: primaryLabel, onPressed: onPrimary),
          ),
        ],
      ),
    );
  }
}
