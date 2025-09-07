import 'package:flutter/material.dart';

class TabNavigationWidget extends StatelessWidget {
  final int selectedTabIndex;
  final Function(int)? onTabChanged;

  const TabNavigationWidget({
    super.key,
    required this.selectedTabIndex,
    this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildTab('Person', 0),
            _buildTab('Income', 1),
            _buildTab('Deductions', 2),
            _buildTab('summary', 3),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    bool isSelected = selectedTabIndex == index;
    return GestureDetector(
      onTap: () {
        onTabChanged?.call(index);
      },
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: isSelected ? const Color(0xFF4F7EFF) : Colors.black54,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 3,
            width: title.length * 8.0,
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF4F7EFF) : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}
