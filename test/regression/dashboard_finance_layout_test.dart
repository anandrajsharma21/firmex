import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firmex/app/navigation/app_sidebar.dart';
import 'package:firmex/core/security/app_permission.dart';
import 'package:firmex/features/dashboard/presentation/widgets/dashboard_finance_overview.dart';
import 'package:firmex/features/finance/data/models/financial_transaction.dart';
import 'package:firmex/features/finance/domain/enums/transaction_status.dart';
import 'package:firmex/features/finance/domain/enums/transaction_type.dart';
import 'package:firmex/features/finance/presentation/monthly_activity_screen.dart';
import 'package:firmex/features/finance/presentation/providers/finance_provider.dart';
import 'package:firmex/features/workspace/presentation/providers/workspace_provider.dart';

const _scope = (organizationId: 'demo-organization', userId: 'demo-user');

void main() {
  testWidgets('Desktop shortcuts follow workspace permissions', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hasPermissionProvider.overrideWith(
            (ref, permission) => permission == AppPermission.viewCustomers,
          ),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: AppSidebar(
              selectedIndex: 0,
              onDestinationSelected: (_) {},
              showModuleShortcuts: true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Customers'), findsOneWidget);
    for (final label in ['Purchases', 'Suppliers', 'Invoices', 'Reports']) {
      expect(find.text(label), findsNothing);
    }
  });

  for (final brightness in Brightness.values) {
    for (final scale in [1.0, 1.5, 2.0]) {
      testWidgets('Financial dashboard fits at $scale in ${brightness.name}', (
        tester,
      ) async {
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final date = DateTime.utc(2026, 12, 1, 12);
        const longTitle =
            'Payment against the annual maintenance contract for testing';
        final transaction = FinancialTransaction(
          id: 'transaction',
          organizationId: _scope.organizationId,
          accountId: 'account',
          type: TransactionType.income,
          status: TransactionStatus.completed,
          amountMinor: 123456789,
          title: longTitle,
          transactionDate: date,
          createdBy: _scope.userId,
          createdAt: date,
          updatedAt: date,
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              monthlyActivityProvider.overrideWith((ref, key) async {
                expect(key.scope, _scope);
                return {'income': 123456789, 'expense': 45000, 'transfer': 0};
              }),
              financialTransactionsProvider(_scope)
                  .overrideWith((ref) => Stream.value([transaction])),
            ],
            child: MaterialApp(
              theme: ThemeData(brightness: brightness),
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.linear(scale)),
                child: child!,
              ),
              home: Scaffold(
                body: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: DashboardFinanceOverview(
                    scope: _scope,
                    onOpenFinance: () {},
                    onOpenReports: () {},
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        for (final width in [320, 360, 390, 768, 1024, 1280, 1920]) {
          await tester.binding.setSurfaceSize(Size(width.toDouble(), 900));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: 'Width $width');
          expect(find.text('Monthly financial activity'), findsOneWidget);
          expect(find.text(longTitle), findsOneWidget);
          expect(find.text(transaction.formattedAmount), findsNWidgets(3));
          expect(find.text('Net cash flow'), findsOneWidget);
          expect(find.text('₹12,34,117.89'), findsOneWidget);
        }
      });
    }
  }
}
