import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../assets/assets.gen.dart';

class SvgIcon extends StatelessWidget {
  final SvgGenImage icon;
  final Color? color;
  final double? size;

  const SvgIcon({super.key, required this.icon, this.color, this.size});

  @override
  Widget build(BuildContext context) {
    final Color effectiveColor = color ?? IconTheme.of(context).color!;
    final double effectiveSize = size ?? IconTheme.of(context).size!;

    return SvgPicture.asset(
      icon.path,
      width: effectiveSize,
      height: effectiveSize,
      colorFilter: ColorFilter.mode(effectiveColor, BlendMode.srcATop),
    );
  }
}
