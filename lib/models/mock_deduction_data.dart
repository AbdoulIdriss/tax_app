import 'package:flutter/material.dart';
import 'deduction_item.dart';

class MockDeductionData {
  static List<DeductionItem> getDeductionItems() {
    return [
      DeductionItem(
        id: '1',
        title: 'Losses from Last year',
        description: 'Account for justified losses from last year',
        icon: Icons.money_off,
        status: DeductionStatus.pending,
      ),
      DeductionItem(
        id: '2',
        title: 'Losses from Last year',
        description: 'Account for justified losses from last year',
        icon: Icons.money_off,
        status: DeductionStatus.uploaded,
        uploadedFileName: 'losses_document.pdf',
        uploadDate: DateTime.now().subtract(const Duration(days: 2)),
      ),
      DeductionItem(
        id: '3',
        title: 'Business Expenses',
        description: 'Deductible business operating expenses',
        icon: Icons.receipt_long,
        status: DeductionStatus.pending,
      ),
      DeductionItem(
        id: '4',
        title: 'Equipment Depreciation',
        description: 'Depreciation on business equipment and assets',
        icon: Icons.build,
        status: DeductionStatus.uploaded,
        uploadedFileName: 'depreciation_schedule.xlsx',
        uploadDate: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];
  }
}
