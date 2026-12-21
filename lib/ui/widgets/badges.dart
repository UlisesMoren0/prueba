import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_icons.dart';
import '../theme/app_text_styles.dart';
import 'svg_icon.dart';

/// Badge status (Neutral, Filled): etiqueta gris con un marcador de color.
///
/// Por defecto usa el marcador ámbar (Warning), el de stock bajo.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    this.marker = AppIcons.toneWarning,
  });

  final String label;

  /// Icono SVG del marcador; `null` para no mostrarlo.
  final String? marker;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (marker != null) SvgIcon(marker!, size: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            child: Text(label, style: AppTextStyles.labelM),
          ),
        ],
      ),
    );
  }
}

/// badge-multiplier: recuadro con texto como «1X».
class MultiplierBadge extends StatelessWidget {
  const MultiplierBadge({super.key, this.label = '1X'});

  final String label;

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
            border: Border.all(color: AppColors.textSecondary, width: 1.5),
            borderRadius: BorderRadius.circular(3),
          ),
          alignment: Alignment.center,
          child: Text(label, style: AppTextStyles.labelS),
        ),
      ),
    );
  }
}
