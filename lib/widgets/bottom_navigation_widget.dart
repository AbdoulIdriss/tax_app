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
            height: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 50,
                    height: 2,
                    decoration: BoxDecoration(
                      color: currentIndex == 0 ? const Color(0xFF4F7EFF) : Colors.transparent,
                    ),
                  ),
                  Container(
                    width: 50,
                    height: 2,
                    decoration: BoxDecoration(
                      color: currentIndex == 1 ? const Color(0xFF4F7EFF) : Colors.transparent,
                    ),
                  ),
                  Container(
                    width: 50,
                    height: 2,
                    decoration: BoxDecoration(
                      color: currentIndex == 2 ? const Color(0xFF4F7EFF) : Colors.transparent,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Navigation items
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildBottomNavItem('assets/home.png', 0),
                  _buildBottomNavItem('assets/chatbot.png', 1),
                  _buildBottomNavItem('assets/person.png', 2),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem(String assetPath, int index) {
    final isActive = currentIndex == index;
    
    return GestureDetector(
      onTap: () {
        onTap?.call(index);
      },
      child: SizedBox(
        width: 60,
        height: 60,
        child: Center(
          child: ColorFiltered(
            colorFilter: ColorFilter.mode(
              isActive ? const Color(0xFF4F7EFF) : Colors.grey.shade400,
              BlendMode.srcIn,
            ),
            child: Image.asset(
              assetPath,
              width: 28,
              height: 28,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
