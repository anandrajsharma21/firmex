import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/india_business_time.dart';
import '../../../../core/widgets/app_widgets.dart';
import '../../../finance/domain/utils/money_utils.dart';
import '../../../finance/presentation/monthly_activity_screen.dart';
import '../../../finance/presentation/providers/finance_provider.dart';

class DashboardFinanceOverview extends ConsumerWidget {
  const DashboardFinanceOverview({
    super.key,
    required this.scope,
    required this.onOpenFinance,
    required this.onOpenReports,
  });

  final FinanceScope scope;
  final VoidCallback onOpenFinance;
  final VoidCallback? onOpenReports;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = IndiaBusinessTime.calendarTime(DateTime.now());
    final provider = monthlyActivityProvider((
      scope: scope,
      year: month.year,
      month: month.month,
    ));
    final totals = ref.watch(provider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppBentoGrid(
          mobileColumns: 1,
          tabletColumns: 3,
          desktopColumns: 3,
          spacing: AppSpacing.lg,
          children: [
            _summaryCard(
              totals,
              'Income',
              Icons.south_west_rounded,
              (values) => values['income']!,
            ),
            _summaryCard(
              totals,
              'Expenses',
              Icons.north_east_rounded,
              (values) => values['expense']!,
            ),
            _summaryCard(
              totals,
              'Net cash flow',
              Icons.account_balance_wallet_outlined,
              (values) => values['income']! - values['expense']!,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        _MonthlyActivity(
          month: month,
          totals: totals,
          onRetry: () => ref.invalidate(provider),
          onOpen: onOpenReports,
        ),
        const SizedBox(height: AppSpacing.lg),
        _RecentTransactions(scope: scope, onOpen: onOpenFinance),
      ],
    );
  }

  Widget _summaryCard(
    AsyncValue<Map<String, int>> totals,
    String title,
    IconData icon,
    int Function(Map<String, int>) amount,
  ) {
    final value = totals.when(
      skipLoadingOnRefresh: false,
      loading: () => 'Loading…',
      error: (_, _) => 'Unavailable',
      data: (values) => MoneyUtils.format(amount(values)),
    );
    return AppMetricCard(title: title, value: value, icon: icon);
  }
}

class _MonthlyActivity extends StatelessWidget {
  const _MonthlyActivity({
    required this.month,
    required this.totals,
    required this.onRetry,
    required this.onOpen,
  });

  final DateTime month;
  final AsyncValue<Map<String, int>> totals;
  final VoidCallback onRetry;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final monthLabel = MaterialLocalizations.of(context).formatMonthYear(month);

    return _OverviewCard(
      title: 'Monthly financial activity',
      action: 'Open reports',
      onOpen: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$monthLabel · INR',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.lg),
          totals.when(
            skipLoadingOnRefresh: false,
            loading: () => const LinearProgressIndicator(
              semanticsLabel: 'Loading monthly financial activity',
            ),
            error: (_, _) => _LoadError(
              message: 'Monthly financial activity is unavailable.',
              onRetry: onRetry,
            ),
            data: (values) {
              final income = values['income']!;
              final expense = values['expense']!;
              final highest = math.max(income, expense);
              if (highest == 0) {
                return const Text('No posted income or expenses this month.');
              }
              final colors = Theme.of(context).colorScheme;
              return Column(
                children: [
                  _ActivityBar(
                    label: 'Income',
                    amountMinor: income,
                    fraction: income / highest,
                    color: colors.primary,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _ActivityBar(
                    label: 'Expenses',
                    amountMinor: expense,
                    fraction: expense / highest,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ActivityBar extends StatelessWidget {
  const _ActivityBar({
    required this.label,
    required this.amountMinor,
    required this.fraction,
    required this.color,
  });

  final String label;
  final int amountMinor;
  final double fraction;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [Text(label), Text(MoneyUtils.format(amountMinor))],
        ),
        const SizedBox(height: AppSpacing.sm),
        ExcludeSemantics(
          child: LinearProgressIndicator(value: fraction, color: color),
        ),
      ],
    );
  }
}

class _RecentTransactions extends ConsumerWidget {
  const _RecentTransactions({required this.scope, required this.onOpen});

  final FinanceScope scope;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = financialTransactionsProvider(scope);
    final localizations = MaterialLocalizations.of(context);
    final typography = Theme.of(context).textTheme;

    return _OverviewCard(
      title: 'Recent transactions',
      action: 'Open finance',
      onOpen: onOpen,
      child: ref
          .watch(provider)
          .when(
            skipLoadingOnRefresh: false,
            loading: () => const LinearProgressIndicator(
              semanticsLabel: 'Loading recent transactions',
            ),
            error: (_, _) => _LoadError(
              message: 'Recent transactions are unavailable.',
              onRetry: () => ref.invalidate(provider),
            ),
            data: (transactions) {
              if (transactions.isEmpty) {
                return const Text('No finance transactions recorded.');
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (index, transaction)
                      in transactions.take(5).indexed) ...[
                    if (index != 0) const Divider(height: AppSpacing.lg),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final date = localizations.formatCompactDate(
                          IndiaBusinessTime.calendarTime(
                            transaction.transactionDate,
                          ),
                        );
                        final details = Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.xs,
                          children: [
                            Text(transaction.type.label),
                            Text(transaction.status.label),
                            Text(date),
                          ],
                        );
                        final title = Text(
                          transaction.title,
                          style: typography.titleSmall,
                        );
                        final amount = Text(
                          transaction.formattedAmount,
                          style: typography.titleSmall,
                        );
                        final scale =
                            MediaQuery.textScalerOf(context).scale(16) / 16;
                        if (constraints.maxWidth < 580 * scale) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              title,
                              const SizedBox(height: AppSpacing.xs),
                              details,
                              const SizedBox(height: AppSpacing.xs),
                              amount,
                            ],
                          );
                        }
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 3, child: title),
                            const SizedBox(width: AppSpacing.lg),
                            Expanded(flex: 3, child: details),
                            const SizedBox(width: AppSpacing.lg),
                            Expanded(
                              flex: 2,
                              child: Align(
                                alignment: AlignmentDirectional.centerEnd,
                                child: amount,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ],
              );
            },
          ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
    required this.title,
    required this.action,
    required this.onOpen,
    required this.child,
  });

  final String title;
  final String action;
  final VoidCallback? onOpen;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.md),
          child,
          if (onOpen != null) ...[
            const SizedBox(height: AppSpacing.sm),
            TextButton(onPressed: onOpen, child: Text(action)),
          ],
        ],
      ),
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(message),
        TextButton(onPressed: onRetry, child: const Text('Retry')),
      ],
    );
  }
}
