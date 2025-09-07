import 'package:flutter/material.dart';
import 'tax_item.dart';

class MockTaxData {
  static List<TaxItem> getTaxItems() {
    return [
      TaxItem(
        id: '1',
        title: 'Personal Income Tax 2024',
        deadline: '23 sept 2024',
        status: TaxItemStatus.overdue,
        icon: Icons.warning,
        iconColor: Colors.white,
        iconBgColor: const Color(0xFFDC2626),
        showArrow: true,
      ),
      TaxItem(
        id: '2',
        title: 'Personal Income Tax 2025',
        deadline: '23 sept 2025',
        status: TaxItemStatus.inProgress,
        progress: 70,
        iconColor: Colors.green,
        iconBgColor: Colors.transparent,
        showArrow: true,
      ),
      TaxItem(
        id: '3',
        title: 'General Income Tax',
        deadline: '23 sept 2024',
        status: TaxItemStatus.completed,
        icon: Icons.check,
        iconColor: Colors.white,
        iconBgColor: const Color(0xFF16A34A),
        showArrow: true,
      ),
      TaxItem(
        id: '4',
        title: 'Corporate Tax Return',
        deadline: '15 dec 2024',
        status: TaxItemStatus.pending,
        icon: Icons.business,
        iconColor: Colors.white,
        iconBgColor: const Color(0xFF4F7EFF),
        showArrow: true,
      ),
      TaxItem(
        id: '5',
        title: 'VAT Declaration',
        deadline: '30 nov 2024',
        status: TaxItemStatus.inProgress,
        progress: 45,
        iconColor: Colors.orange,
        iconBgColor: Colors.transparent,
        showArrow: true,
      ),
      TaxItem(
        id: '6',
        title: 'Withholding Tax',
        deadline: '10 oct 2024',
        status: TaxItemStatus.completed,
        icon: Icons.check_circle,
        iconColor: Colors.white,
        iconBgColor: const Color(0xFF16A34A),
        showArrow: true,
      ),
    ];
  }
}
