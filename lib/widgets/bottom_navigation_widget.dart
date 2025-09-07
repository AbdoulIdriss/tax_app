import 'package:flutter/material.dart';

class BottomNavigationWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int)? onTap;

  const BottomNavigationWidget({
    super.key,
    this.currentIndex = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top indicator line
          Container(
            height: 3,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    color: currentIndex == 0 ? const Color(0xFF4F7EFF) : Colors.transparent,
                  ),
                ),
                Expanded(
                  child: Container(
                    color: currentIndex == 1 ? const Color(0xFF4F7EFF) : Colors.transparent,
                  ),
                ),
                Expanded(
                  child: Container(
                    color: currentIndex == 2 ? const Color(0xFF4F7EFF) : Colors.transparent,
                  ),
                ),
              ],
            ),
          ),
          
          // Navigation items
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBottomNavItem(Icons.home_outlined, 0),
                _buildBottomNavItem(Icons.psychology_outlined, 1),
                _buildBottomNavItem(Icons.person_outline, 2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem(IconData icon, int index) {
    final isActive = currentIndex == index;
    
    return GestureDetector(
      onTap: () {
        onTap?.call(index);
      },
      child: Container(
        width: 60,
        height: 60,
        child: Center(
          child: Icon(
            icon,
            color: isActive ? const Color(0xFF4F7EFF) : Colors.grey.shade400,
            size: 28,
          ),
        ),
      ),
    );
  }
}
