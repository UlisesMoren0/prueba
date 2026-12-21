import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Estilos de texto del sistema de diseño (tamaño / interlineado / tracking).
abstract final class AppTextStyles {
  static const titleL = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w600,
    height: 28 / 19,
    letterSpacing: -0.3,
    color: AppColors.textPrimary,
  );
  static const titleS = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 20 / 15,
    letterSpacing: -0.1,
    color: AppColors.textPrimary,
  );
  static const bodyM = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    height: 20 / 15,
    letterSpacing: -0.1,
    color: AppColors.textPrimary,
  );
  static const labelL = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: 20 / 15,
    letterSpacing: -0.1,
    color: AppColors.textPrimary,
  );
  static const labelM = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 16 / 13,
    color: AppColors.textPrimary,
  );
  static const labelS = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 16 / 11,
    letterSpacing: 0.5,
    color: AppColors.textSecondary,
  );
}
