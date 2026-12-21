import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/localization/app_strings.dart';
import '../../core/security/app_permission.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/firmex_colors.dart';
import '../../core/widgets/app_logo.dart';
import '../../features/workspace/presentation/providers/workspace_provider.dart';
import '../router/app_routes.dart';
import 'navigation_destination.dart';

class AppSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final bool expanded;
  final VoidCallback? onToggleExpanded;
  final bool showModuleShortcuts;

  const AppSidebar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.expanded = true,
    this.onToggleExpanded,
    this.showModuleShortcuts = false,
  });

  @override
  Widget build(BuildContext context) {
    final destinations = FirmexNavigationDestination.destinations;
    final strings = AppStrings.of(context);
    final typography = Theme.of(context).textTheme;

    return Material(
      color: FirmexColors.midnight,
      child: SizedBox(
        width: expanded ? 240 : 80,
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.sm),
            children: [
              const SizedBox(height: AppSpacing.sm),
              if (expanded)
                Row(
                  children: [
                    const AppLogo(size: 36, showShadow: false),
                    const SizedBox(width: AppSpacing.xs),
                    const Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: AppWordmark(onDark: true, height: 15),
                      ),
                    ),
                    if (onToggleExpanded != null) _toggleButton(),
                  ],
                )
              else ...[
                const Center(child: AppLogo(size: 36, showShadow: false)),
                if (onToggleExpanded != null) Center(child: _toggleButton()),
              ],
              const SizedBox(height: AppSpacing.lg),
              if (expanded)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Text(
                    strings.text(AppText.workspace),
                    style: typography.labelMedium?.copyWith(
                      color: FirmexColors.mutedOnMidnight,
                    ),
                  ),
                ),
              for (final (index, item) in destinations.indexed)
                _SidebarItem(
                  label: strings.text(item.label),
                  icon: selectedIndex == index ? item.selectedIcon : item.icon,
                  selected: selectedIndex == index,
                  expanded: expanded,
                  onTap: () => onDestinationSelected(index),
                ),
              if (expanded && showModuleShortcuts) const _WorkspaceShortcuts(),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Divider(color: FirmexColors.outlineOnMidnight),
              ),
              _SidebarItem(
                label: strings.text(AppText.appearance),
                icon: Icons.palette_outlined,
                selected: false,
                expanded: expanded,
                onTap: () => context.push(AppRoutes.appearance),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _toggleButton() {
    return IconButton(
      tooltip: expanded ? 'Collapse sidebar' : 'Expand sidebar',
      onPressed: onToggleExpanded,
      color: FirmexColors.mutedOnMidnight,
      focusColor: FirmexColors.champagne.withValues(alpha: 0.24),
      hoverColor: FirmexColors.ivory.withValues(alpha: 0.12),
      icon: Icon(expanded ? Icons.menu_open_rounded : Icons.menu_rounded),
    );
  }
}

class _WorkspaceShortcuts extends ConsumerWidget {
  const _WorkspaceShortcuts();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const shortcuts = [
      (
        AppPermission.viewPurchases,
        AppRoutes.purchases,
        Icons.shopping_cart_outlined,
        'Purchases',
      ),
      (
        AppPermission.viewCustomers,
        AppRoutes.customers,
        Icons.people_outline,
        'Customers',
      ),
      (
        AppPermission.viewSuppliers,
        AppRoutes.suppliers,
        Icons.local_shipping_outlined,
        'Suppliers',
      ),
      (
        AppPermission.cancelInvoice,
        AppRoutes.invoices,
        Icons.receipt_long_outlined,
        'Invoices',
      ),
      (
        AppPermission.viewFinance,
        AppRoutes.reports,
        Icons.bar_chart_outlined,
        'Reports',
      ),
    ];
    return Column(
      children: [
        for (final (permission, route, icon, label) in shortcuts)
          if (ref.watch(hasPermissionProvider(permission)))
            _SidebarItem(
              label: label,
              icon: icon,
              selected: false,
              expanded: true,
              onTap: () => context.push(route),
            ),
      ],
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final bool expanded;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.expanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? FirmexColors.champagne : FirmexColors.ivory;
    const radius = BorderRadius.all(Radius.circular(AppSpacing.radiusMd));

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: Semantics(
          selected: selected,
          label: expanded ? null : label,
          child: Ink(
            decoration: BoxDecoration(
              color: selected ? color.withValues(alpha: 0.12) : null,
              borderRadius: radius,
            ),
            child: InkWell(
              onTap: onTap,
              borderRadius: radius,
              focusColor: FirmexColors.champagne.withValues(alpha: 0.24),
              hoverColor: FirmexColors.ivory.withValues(alpha: 0.10),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    mainAxisAlignment: expanded
                        ? MainAxisAlignment.start
                        : MainAxisAlignment.center,
                    children: [
                      Icon(icon, color: color, size: 22),
                      if (expanded) ...[
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            label,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(color: color),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
