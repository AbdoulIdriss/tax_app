class TaxSummary {
  final double grossIncome;
  final double taxSavings;
  final double taxableIncome;
  final double totalTax;
  final double taxAlreadyPaid;
  final double taxRefund;
  final bool hasErrors;
  final String? errorMessage;

  TaxSummary({
    required this.grossIncome,
    required this.taxSavings,
    required this.taxableIncome,
    required this.totalTax,
    required this.taxAlreadyPaid,
    required this.taxRefund,
    this.hasErrors = false,
    this.errorMessage,
  });
}
