import 'package:tax_app/models/tax_summary.dart';

class MockSummaryData {

  static TaxSummary getNormalTaxSummary() {
    return TaxSummary(
      grossIncome: 2300000,
      taxSavings: 50000,
      taxableIncome: 2150000,
      totalTax: 2150000,
      taxAlreadyPaid: 0,
      taxRefund: 0,
      hasErrors: false,
    );
  }

  static TaxSummary getErrorTaxSummary() {
    return TaxSummary(
      grossIncome: 2300000,
      taxSavings: 50000,
      taxableIncome: 2150000,
      totalTax: 2150000,
      taxAlreadyPaid: 0,
      taxRefund: 0,
      hasErrors: true,
      errorMessage: "Your Return seems to be lacking important details",
    );
  }

  // You can add more mock scenarios
  static TaxSummary getRefundTaxSummary() {
    return TaxSummary(
      grossIncome: 1800000,
      taxSavings: 150000,
      taxableIncome: 1650000,
      totalTax: 400000,
      taxAlreadyPaid: 500000,
      taxRefund: 100000,
      hasErrors: false,
    );
  }
}