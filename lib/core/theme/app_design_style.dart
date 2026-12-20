import 'app_spacing.dart';

enum AppDesignStyle { luxury, minimal, modern }

extension AppDesignStyleExtension on AppDesignStyle {
  String get title {
    switch (this) {
      case AppDesignStyle.luxury:
        return 'Firmex';
      case AppDesignStyle.minimal:
        return 'Apple-style Minimal';
      case AppDesignStyle.modern:
        return 'Modern Business Pro';
    }
  }

  String get description {
    switch (this) {
      case AppDesignStyle.luxury:
        return 'Midnight navy, warm neutrals and champagne accents';
      case AppDesignStyle.minimal:
        return 'Clean, simple and distraction-free';
      case AppDesignStyle.modern:
        return 'Vibrant, productive and data-focused';
    }
  }

  double get cardRadius {
    switch (this) {
      case AppDesignStyle.luxury:
        return AppSpacing.radiusMd;
      case AppDesignStyle.minimal:
        return 22;
      case AppDesignStyle.modern:
        return 20;
    }
  }

  double get buttonRadius {
    switch (this) {
      case AppDesignStyle.luxury:
        return AppSpacing.radiusMd;
      case AppDesignStyle.minimal:
        return 100;
      case AppDesignStyle.modern:
        return 16;
    }
  }

  double get inputRadius {
    switch (this) {
      case AppDesignStyle.luxury:
        return AppSpacing.radiusMd;
      case AppDesignStyle.minimal:
        return 14;
      case AppDesignStyle.modern:
        return 16;
    }
  }
}
