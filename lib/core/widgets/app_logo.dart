import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../theme/firmex_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = 100,
    this.showShadow = true,
    this.showBackground = true,
  });

  final double size;
  final bool showShadow;
  final bool showBackground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(showBackground ? size * 0.12 : 0),
      decoration: BoxDecoration(
        color: showBackground ? FirmexColors.midnight : null,
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: showShadow && showBackground
            ? [
                BoxShadow(
                  color: FirmexColors.midnight.withValues(alpha: 0.16),
                  blurRadius: size * 0.2,
                  offset: Offset(0, size * 0.06),
                ),
              ]
            : null,
      ),
      alignment: Alignment.center,
      child: Image.asset(
        AppConstants.logoAsset,
        fit: BoxFit.contain,
        semanticLabel: '${AppConstants.appName} FX logo',
      ),
    );
  }
}

class AppWordmark extends StatelessWidget {
  const AppWordmark({super.key, required this.onDark, required this.height});

  final bool onDark;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      onDark ? AppConstants.wordmarkOnDark : AppConstants.wordmarkOnLight,
      height: height,
      fit: BoxFit.contain,
      semanticLabel: AppConstants.appName,
    );
  }
}
