import 'package:flutter/material.dart';

enum IssueType {
  warning,
  error,
}

class TaxIssue {
  final String message;
  final IssueType type;

  TaxIssue({
    required this.message,
    required this.type,
  });
}

class MockTaxIssuesData {
  static List<TaxIssue> getTaxIssues() {
    return [
      TaxIssue(
        message: "Anual revenue not entered corrected",
        type: IssueType.warning,
      ),
      TaxIssue(
        message: "Unrealistic Rental Revenue",
        type: IssueType.warning,
      ),
      TaxIssue(
        message: "Anual revenue not entered corrected",
        type: IssueType.error,
      ),
      TaxIssue(
        message: "Anual revenue not entered corrected",
        type: IssueType.error,
      ),
      TaxIssue(
        message: "Government employees earn more..",
        type: IssueType.error,
      ),
      TaxIssue(
        message: "Failed to validate tax payers number",
        type: IssueType.error,
      ),
    ];
  }
}

class SummaryFailureScreen extends StatefulWidget {
  const SummaryFailureScreen({super.key});

  @override
  State<SummaryFailureScreen> createState() => _SummaryFailureScreenState();
}

class _SummaryFailureScreenState extends State<SummaryFailureScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;
  List<TaxIssue> issues = [];

  @override
  void initState() {
    super.initState();
    issues = MockTaxIssuesData.getTaxIssues();
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<double>(
      begin: 30.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 0.8, curve: Curves.easeOut),
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black12,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xFF1A1A1A),
            size: 20,
          ),
        ),
        title: const Text(
          'Tax Issues',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A1A),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header message
                  AnimatedBuilder(
                    animation: _animationController,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _slideAnimation.value),
                        child: Opacity(
                          opacity: _fadeAnimation.value,
                          child: const Text(
                            'We found the following issues with your return',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A1A),
                              height: 1.3,
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 40),

                  // Issues list
                  ...issues.asMap().entries.map((entry) {
                    int index = entry.key;
                    TaxIssue issue = entry.value;
                    
                    return AnimatedBuilder(
                      animation: _animationController,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, _slideAnimation.value * 0.5),
                          child: Opacity(
                            opacity: _fadeAnimation.value,
                            child: Padding(
                              padding: EdgeInsets.only(
                                bottom: index == issues.length - 1 ? 0 : 24,
                              ),
                              child: _buildIssueItem(issue),
                            ),
                          ),
                        );
                      },
                    );
                  }).toList(),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // Continue button
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Color(0xFFE5E7EB), width: 1),
              ),
            ),
            child: SafeArea(
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _slideAnimation.value * 0.3),
                    child: Opacity(
                      opacity: _fadeAnimation.value,
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            _handleContinue();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4F7EFF),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Continue',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIssueItem(TaxIssue issue) {
    Color iconColor;
    Color textColor;
    IconData iconData;
    
    switch (issue.type) {
      case IssueType.warning:
        iconColor = const Color(0xFFF59E0B);
        textColor = const Color(0xFF1A1A1A);
        iconData = Icons.play_arrow;
        break;
      case IssueType.error:
        iconColor = const Color(0xFFEF4444);
        textColor = const Color(0xFFDC2626);
        iconData = Icons.warning;
        break;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.1),
            shape: issue.type == IssueType.warning ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: issue.type == IssueType.error 
                ? BorderRadius.circular(4) 
                : null,
          ),
          child: Icon(
            iconData,
            color: iconColor,
            size: issue.type == IssueType.warning ? 16 : 14,
          ),
        ),
        
        const SizedBox(width: 16),
        
        // Message
        Expanded(
          child: Text(
            issue.message,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: textColor,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  void _handleContinue() {
    // Show dialog asking user what they want to do
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          'Issues Found',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A1A),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your tax return has ${issues.where((i) => i.type == IssueType.error).length} errors and ${issues.where((i) => i.type == IssueType.warning).length} warnings.',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'What would you like to do?',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // Go back to fix issues
            },
            child: const Text(
              'Fix Issues',
              style: TextStyle(
                color: Color(0xFF4F7EFF),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showProceedWarning();
            },
            child: const Text(
              'Proceed Anyway',
              style: TextStyle(
                color: Color(0xFF6B7280),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showProceedWarning() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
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
            const Text(
              'Warning',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
        content: const Text(
          'Proceeding with errors may result in your tax return being rejected or requiring additional review. Are you sure you want to continue?',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF6B7280),
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: Color(0xFF6B7280),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Proceeding with tax return...'),
                  backgroundColor: Color(0xFFF59E0B),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
            ),
            child: const Text(
              'Proceed',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}