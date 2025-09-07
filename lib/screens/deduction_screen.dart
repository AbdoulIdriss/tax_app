import 'package:flutter/material.dart';
import '../models/mock_deduction_data.dart';
import '../models/deduction_item.dart';

class DeductionScreen extends StatefulWidget {
  const DeductionScreen({super.key});

  @override
  State<DeductionScreen> createState() => _DeductionScreenState();
}

class _DeductionScreenState extends State<DeductionScreen> {
  List<DeductionItem> deductionItems = [];

  @override
  void initState() {
    super.initState();
    deductionItems = MockDeductionData.getDeductionItems();
  }

  @override
  Widget build(BuildContext context) {
        return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Deduction Categories List
            Expanded(
              child: ListView.builder(
                itemCount: deductionItems.length,
                itemBuilder: (context, index) {
                  final deduction = deductionItems[index];
                  return _buildDeductionCard(deduction);
                },
                // Add key for better performance
                key: const ValueKey('deduction_list'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeductionCard(DeductionItem deduction) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          if (deduction.status == DeductionStatus.pending) {
            _handleDeductionTap(deduction);
          }
        },
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF4F7EFF),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Icon(
                  deduction.icon,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),

              // Title and Description
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deduction.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      deduction.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6B7280),
                        height: 1.2,
                      ),
                    ),
                    // Show uploaded file info if available
                    if (deduction.uploadedFileName != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        'Uploaded: ${deduction.uploadedFileName}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF059669),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Action Button/Indicator
              _buildActionButton(deduction),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(DeductionItem deduction) {
    switch (deduction.status) {
      case DeductionStatus.pending:
        return Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFE5E7EB),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.keyboard_arrow_right,
            color: Color(0xFF6B7280),
            size: 20,
          ),
        );
      case DeductionStatus.uploaded:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF4F7EFF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.attach_file,
                color: Colors.white,
                size: 16,
              ),
              const SizedBox(width: 6),
              const Text(
                'Upload File',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        );
      case DeductionStatus.completed:
        return Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: Color(0xFF059669),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check,
            color: Colors.white,
            size: 18,
          ),
        );
    }
  }

  void _handleDeductionTap(DeductionItem deduction) {
    // Handle navigation or file upload based on deduction type
    if (deduction.title == 'Losses from Last year') {
      _showLossesOptions(deduction);
    } else {
      _showFileUploadDialog(deduction);
    }
  }

  void _showLossesOptions(DeductionItem deduction) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Text(
              'Losses from Last Year',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 24),
            _buildBottomSheetOption(
              icon: Icons.visibility_outlined,
              title: 'View Details',
              subtitle: 'Review loss documentation',
              onTap: () {
                Navigator.pop(context);
                // Navigate to details screen
              },
            ),
            const SizedBox(height: 12),
            _buildBottomSheetOption(
              icon: Icons.upload_file_outlined,
              title: 'Upload Documentation',
              subtitle: 'Upload supporting documents',
              onTap: () {
                Navigator.pop(context);
                _showFileUploadDialog(deduction);
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSheetOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFE5E7EB)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF4F7EFF),
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_right,
              color: Color(0xFF6B7280),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showFileUploadDialog(DeductionItem deduction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Upload File for ${deduction.title}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A1A),
          ),
        ),
        content: const Text(
          'Select a file to upload for this deduction.',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF6B7280),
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
              _simulateFileUpload(deduction);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4F7EFF),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Upload',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  void _simulateFileUpload(DeductionItem deduction) {
    // Simulate file upload
    final index = deductionItems.indexWhere((item) => item.id == deduction.id);
    if (index != -1) {
      // Only setState if item actually exists and needs updating
      final currentItem = deductionItems[index];
      if (currentItem.status != DeductionStatus.uploaded) {
        setState(() {
          deductionItems[index] = DeductionItem(
            id: deduction.id,
            title: deduction.title,
            description: deduction.description,
            icon: deduction.icon,
            status: DeductionStatus.uploaded,
            uploadedFileName: '${deduction.title.toLowerCase().replaceAll(' ', '_')}.pdf',
            uploadDate: DateTime.now(),
          );
        });
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('File uploaded for ${deduction.title}'),
        backgroundColor: const Color(0xFF059669),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
