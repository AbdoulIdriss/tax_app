import 'package:flutter/material.dart';
import 'package:tax_app/screens/summary_screen.dart';
import '../widgets/bottom_navigation_widget.dart';
import '../widgets/tab_navigation_widget.dart';
import 'person_screen.dart';
import 'income_screen.dart';
import 'deduction_screen.dart';
import 'pages/chatbot_screen.dart';
import 'pages/profile_screen.dart';

class ContentScreen extends StatefulWidget {
  const ContentScreen({
    super.key 
  });

  @override
  State<ContentScreen> createState() => _ContentScreenState();
}

class _ContentScreenState extends State<ContentScreen> {
  int _selectedTabIndex = 0;
  int _bottomNavIndex = 0; // Start with home selected
  bool _isTotalDueSelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        shadowColor: Colors.black12,
        toolbarHeight: 150,
        automaticallyImplyLeading: false,
        flexibleSpace: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const SizedBox(height: 10),
                // Total Due/Refund Toggle
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isTotalDueSelected = true;
                        });
                      },
                      child: Text(
                        'Total Due',
                        style: TextStyle(
                          fontSize: 12,
                          color: _isTotalDueSelected ? const Color(0xFF4F7EFF) : Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isTotalDueSelected = false;
                        });
                      },
                      child: Text(
                        'Total refund',
                        style: TextStyle(
                          fontSize: 12,
                          color: !_isTotalDueSelected ? const Color(0xFF4F7EFF) : Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Amount Display
                Text(
                  _isTotalDueSelected ? 'XAF 284,000' : 'XAF 0',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          TabNavigationWidget(
            selectedTabIndex: _selectedTabIndex,
            onTabChanged: (index) {
              setState(() {
                _selectedTabIndex = index;
              });
            },
          ),
          // Tab Content
          Expanded(
            child: _buildTabContent(),
          ),
        ],
      ),
      // Bottom Navigation
      bottomNavigationBar: BottomNavigationWidget(
        currentIndex: _bottomNavIndex,
        onTap: (index) {
          setState(() {
            _bottomNavIndex = index;
          });
          _handleBottomNavigation(index);
        },
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTabIndex) {
      case 0:
        return const PersonScreen();
      case 1:
        return const IncomeScreen();
      case 2:
        return const DeductionScreen();
      case 3:
        return const SummaryScreen();
      default:
        return const PersonScreen();
    }
  }

  Widget _buildPlaceholderTab(String tabName) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.construction,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 20),
            Text(
              '$tabName Screen',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Coming Soon...',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleBottomNavigation(int index) {
    switch (index) {
      case 0:
        // Stay on Content Screen when home is clicked (since we came from home)
        // Don't navigate back to home to avoid losing current tab state
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ChatbotScreen()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ProfileScreen()),
        );
        break;
    }
  }
}