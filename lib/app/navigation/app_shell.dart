import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/feature_availability.dart';
import '../../core/theme/app_spacing.dart';
import 'app_sidebar.dart';
import 'premium_bottom_navigation.dart';

class AppShell extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const AppShell({super.key, required this.navigationShell});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  bool _sidebarCollapsed = false;

  void _selectDestination(int index) {
    final navigationShell = widget.navigationShell;
    navigationShell.goBranch(
      index,

      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final navigationShell = widget.navigationShell;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final useSidebar = width >= AppSpacing.tabletBreakpoint;

        final canExpandSidebar = width >= AppSpacing.desktopBreakpoint;

        return Scaffold(
          body: Row(
            children: [
              if (useSidebar)
                AppSidebar(
                  selectedIndex: navigationShell.currentIndex,

                  onDestinationSelected: _selectDestination,

                  expanded: canExpandSidebar && !_sidebarCollapsed,
                  showModuleShortcuts:
                      FeatureAvailability.showDevelopmentModules,
                  onToggleExpanded: canExpandSidebar
                      ? () => setState(
                          () => _sidebarCollapsed = !_sidebarCollapsed,
                        )
                      : null,
                ),

              Expanded(child: navigationShell),
            ],
          ),

          bottomNavigationBar: useSidebar
              ? null
              : PremiumBottomNavigation(
                  selectedIndex: navigationShell.currentIndex,

                  onDestinationSelected: _selectDestination,
                ),
        );
      },
    );
  }
}
