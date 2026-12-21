import 'package:flutter/material.dart';

import '../../core/constants/feature_availability.dart';
import '../../core/localization/app_strings.dart';
import '../router/app_routes.dart';

class FirmexNavigationDestination {
  final AppText label;
  final String route;
  final IconData icon;
  final IconData selectedIcon;

  const FirmexNavigationDestination({
    required this.label,
    required this.route,
    required this.icon,
    required this.selectedIcon,
  });

  static const destinations = [
    FirmexNavigationDestination(
      label: AppText.home,
      route: AppRoutes.home,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),

    FirmexNavigationDestination(
      label: AppText.finance,
      route: AppRoutes.finance,
      icon: Icons.account_balance_wallet_outlined,
      selectedIcon: Icons.account_balance_wallet_rounded,
    ),

    if (FeatureAvailability.showDevelopmentModules) ...[
      FirmexNavigationDestination(
        label: AppText.sales,
        route: AppRoutes.sales,
        icon: Icons.shopping_bag_outlined,
        selectedIcon: Icons.shopping_bag_rounded,
      ),
      FirmexNavigationDestination(
        label: AppText.stock,
        route: AppRoutes.stock,
        icon: Icons.inventory_2_outlined,
        selectedIcon: Icons.inventory_2_rounded,
      ),
    ],

    FirmexNavigationDestination(
      label: AppText.more,
      route: AppRoutes.more,
      icon: Icons.grid_view_outlined,
      selectedIcon: Icons.grid_view_rounded,
    ),
  ];
}
