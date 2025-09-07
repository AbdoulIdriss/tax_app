import 'package:flutter/material.dart';
import 'income_revenue.dart';

class MockIncomeData {
  static List<IncomeRevenue> getIncomeRevenues() {
    return [
      IncomeRevenue(
        id: '1',
        title: 'L66. Revenue from regulated or high-margin sectors',
        description: 'Income from sectors with controlled pricing or high-profit margins',
        icon: Icons.trending_up,
        status: IncomeStatus.completed,
      ),
      IncomeRevenue(
        id: '2',
        title: 'L66. Commercial Revenue',
        description: 'Income from sectors with controlled pricing or high-profit margins',
        icon: Icons.business,
        status: IncomeStatus.inProgress,
        progress: 20,
      ),
      IncomeRevenue(
        id: '3',
        title: 'L66. Forestry Revenue',
        description: 'Income from sectors with controlled pricing or high-profit margins',
        icon: Icons.park,
        status: IncomeStatus.pending,
      ),
    ];
  }
}
