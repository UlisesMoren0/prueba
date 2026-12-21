import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'svg_icon.dart';

/// Avatar Display cuadrado de 46.
///
/// Con [text] es Filled (fondo oscuro y texto blanco); con [icon] es Plain
/// (fondo claro con icono de 22). Si [count] es mayor que 0 muestra la
/// insignia azul de cantidad en la esquina superior derecha.
class AvatarSquare extends StatelessWidget {
  const AvatarSquare.text(String this.text, {super.key, this.count = 0})
    : icon = null;

  const AvatarSquare.icon(String this.icon, {super.key, this.count = 0})
    : text = null;

  final String? text;
  final String? icon;
  final int count;

  static const double size = 46;

  @override
  Widget build(BuildContext context) {
    final isIcon = icon != null;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: isIcon
                    ? AppColors.decorationSurface7
                    : AppColors.decorationFill7,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Center(
                child: isIcon
                    ? SvgIcon(icon!, size: 22)
                    : Opacity(
                        opacity: 0.9,
                        child: Text(
                          text!,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.titleS.copyWith(
                            color: AppColors.textInverse,
                          ),
                        ),
                      ),
              ),
            ),
          ),
          if (count > 0)
            Positioned(top: 0, right: 0, child: _CountBadge(count: count)),
        ],
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 24, maxWidth: 30),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.brand,
        border: Border.all(color: AppColors.surface0),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '$count',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: AppTextStyles.labelM.copyWith(color: AppColors.textInverse),
      ),
    );
  }
}
