import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_icons.dart';
import '../theme/app_text_styles.dart';
import 'avatar_square.dart';

/// Fila de lista (Mobile / Item preview): elemento a la izquierda, contenido
/// y elemento a la derecha, con divisor interior en la parte inferior.
class AppListRow extends StatelessWidget {
  const AppListRow({
    super.key,
    required this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final Widget leading;
  final String? title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface0,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, top: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              leading,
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
                            Expanded(child: _texts()),
                            if (trailing != null) ...[
                              const SizedBox(width: 8),
                              trailing!,
                            ],
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: SvgPicture.asset(
                        AppIcons.insetDivider,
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

  Widget _texts() {
    if (title == null && subtitle == null) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null)
          Text(
            title!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.labelL,
          ),
        if (title != null && subtitle != null) const SizedBox(height: 2),
        if (subtitle != null) Text(subtitle!, style: AppTextStyles.bodyM),
      ],
    );
  }
}

/// Fila de acción «Añadir …» con un «+» y borde superior.
class AddItemRow extends StatelessWidget {
  const AddItemRow({super.key, required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface0,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.borderSubtle)),
          ),
          child: Row(
            children: [
              const AvatarSquare.icon(AppIcons.addersLightAdd),
              const SizedBox(width: 16),
              Expanded(child: Text(label, style: AppTextStyles.labelL)),
            ],
          ),
        ),
      ),
    );
  }
}
