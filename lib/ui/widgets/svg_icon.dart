import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Icono SVG cuadrado desde assets (ver `AppIcons`).
class SvgIcon extends StatelessWidget {
  const SvgIcon(this.asset, {super.key, this.size = 20});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(asset, width: size, height: size);
  }
}
