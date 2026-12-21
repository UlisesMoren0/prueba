import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_icons.dart';
import '../theme/app_text_styles.dart';
import 'buttons.dart';
import 'svg_icon.dart';

/// Search / Pill: buscador en forma de píldora, con botón de escanear opcional.
class SearchPill extends StatelessWidget {
  const SearchPill({
    super.key,
    this.controller,
    this.onChanged,
    this.hintText = 'Buscar',
    this.onScan,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String hintText;

  /// Si se indica, muestra el botón de escanear código de barras.
  final VoidCallback? onScan;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        border: Border.all(color: AppColors.borderSubtle),
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  const SvgIcon(AppIcons.search, size: 20),
                  const SizedBox(width: 14),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onChanged: onChanged,
                      style: AppTextStyles.bodyM,
                      cursorColor: AppColors.brand,
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                        ),
                        hintText: hintText,
                        hintStyle: AppTextStyles.bodyM.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (onScan != null)
            AppIconButton(
              icon: AppIcons.barcodeScan,
              tooltip: 'Escanear código de barras',
              onPressed: onScan,
            ),
        ],
      ),
    );
  }
}
