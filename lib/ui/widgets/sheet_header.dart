import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_icons.dart';
import '../theme/app_text_styles.dart';
import 'buttons.dart';

/// Sheet Header (Use=Close): título a la izquierda y botón de cerrar.
class SheetHeader extends StatelessWidget {
  const SheetHeader({super.key, required this.title, required this.onClose});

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
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.titleL,
              ),
            ),
          ),
          const SizedBox(width: 8),
          AppIconButton(
            icon: AppIcons.close,
            background: AppColors.tonal,
            tooltip: 'Cerrar',
            onPressed: onClose,
          ),
        ],
      ),
    );
  }
}
