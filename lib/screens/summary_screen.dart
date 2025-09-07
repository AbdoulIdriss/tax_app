import 'package:flutter/material.dart';
import 'package:tax_app/models/mock_summary.dart';
import 'package:tax_app/models/tax_summary.dart';
import 'summary_success_screen.dart';
import 'summary_failure_screen.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  TaxSummary? taxSummary;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTaxSummary();
  }

  Future<void> _loadTaxSummary() async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));
    
    // Randomly show error or normal state for demo
    final hasError = DateTime.now().millisecond % 3 == 0; // 33% chance of error
    
    // Only setState if widget is still mounted
    if (mounted) {
      setState(() {
        taxSummary = hasError 
            ? MockSummaryData.getErrorTaxSummary()
            : MockSummaryData.getNormalTaxSummary();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: isLoading ? _buildLoadingState() : _buildContent(),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4F7EFF)),
          ),
          SizedBox(height: 16),
          Text(
            'Calculating your tax summary...',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (taxSummary == null) {
      return const Center(
        child: Text(
          'Unable to load tax summary',
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF6B7280),
          ),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with regime toggle
          _buildHeader(),
          const SizedBox(height: 24),

          // Error banner (if has errors)
          if (taxSummary!.hasErrors) ...[
            _buildErrorBanner(),
            const SizedBox(height: 20),
          ],

          // Tax Summary title
          const Text(
            'Tax Summary',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 32),

          // Summary items
          _buildSummaryItem('Gross Income', taxSummary!.grossIncome),
          _buildSummaryItem('Your Tax Savings', taxSummary!.taxSavings),
          _buildSummaryItem('Taxable Income', taxSummary!.taxableIncome),
          _buildSummaryItem('Total Tax', taxSummary!.totalTax),
          _buildSummaryItem('Tax Already Paid', taxSummary!.taxAlreadyPaid),
          _buildSummaryItem('Tax Refund', taxSummary!.taxRefund, isLast: true),

          const SizedBox(height: 60),

          // File Now button
          _buildFileNowButton(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF7ED),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.wb_sunny_outlined,
            color: Color(0xFFF59E0B),
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'Your Tax Regime',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFFED7AA),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Simplified',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF92400E),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 16,
                height: 16,
                decoration: const BoxDecoration(
                  color: Color(0xFFF59E0B),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildErrorBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Color(0xFFEF4444),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.warning,
              color: Colors.white,
              size: 14,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              taxSummary!.errorMessage ?? 'There are errors in your return',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFFDC2626),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SummaryFailureScreen(),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'Review',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, double amount, {bool isLast = false}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6B7280), // Medium grey
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'XAF ${_formatAmount(amount)}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black, // Pure black
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.grey.withValues(alpha: 0.0),
                  Colors.grey.withValues(alpha: 0.3),
                  Colors.grey.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFileNowButton() {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          // Handle file now action
          _showFileNowDialog();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF16A34A),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          elevation: 2,
          shadowColor: const Color(0xFF16A34A).withValues(alpha: 0.3),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.send,
              size: 18,
            ),
            const SizedBox(width: 8),
            const Text(
              'File Now',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFileNowDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          'File Tax Return',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Are you ready to file your tax return?',
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 16),
            if (taxSummary!.hasErrors)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.warning_amber,
                      color: Color(0xFFEF4444),
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Please resolve all errors before filing',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFFDC2626),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Color(0xFF6B7280)),
            ),
          ),
          ElevatedButton(
            onPressed: taxSummary!.hasErrors ? null : () {
              Navigator.pop(context);
              _handleFileTaxReturn();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF16A34A),
              foregroundColor: Colors.white,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _handleFileTaxReturn() {
    // Navigate to success or failure screen based on whether there are errors
    if (taxSummary != null && taxSummary!.hasErrors) {
      // Navigate to failure screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SummaryFailureScreen(),
        ),
      );
    } else {
      // Navigate to success screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SummarySuccessScreen(),
        ),
      );
    }
  }

  String _formatAmount(double amount) {
    // Format amount with commas
    return amount.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }
}