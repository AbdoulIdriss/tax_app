import 'package:flutter/material.dart';
import 'package:tax_app/screens/content_screen.dart';
import '../../models/mock_news_data.dart';
import '../../models/mock_tax_data.dart';
import '../../widgets/news_article_widget.dart';
import '../../widgets/tax_item_widget.dart';
import '../../widgets/bottom_navigation_widget.dart';

import 'chatbot_screen.dart';
import 'profile_screen.dart';
import 'news_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            height: 150,
            decoration: const BoxDecoration(color: Color(0xFF4F7EFF)),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    // Hamburger Menu
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.menu,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const Spacer(),
                    // Logo and Title
                    Row(
                      children: [
                        Container(
                          width: 22,
                          height: 22,
                            decoration: const BoxDecoration(
                              color: Color(0xFF4D6CF5),
                              shape: BoxShape.circle,
                            ),
                          child: Image.asset(
                            'assets/home-logo.png',
                            width: 20,
                            height: 20,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Tax Lion',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Empty space for balance
                    const SizedBox(width: 40),
                  ],
                ),
              ),
            ),
          ),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Good morning',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Idriss Katana',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Tax Items List
                  ...MockTaxData.getTaxItems().take(3).map((taxItem) => 
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: TaxItemWidget(
                        taxItem: taxItem,
                        onTap: () {
                          if (taxItem.title == 'Personal Income Tax 2025') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ContentScreen(),
                              ),
                            );
                          } else {
                            print('Tax item tapped: ${taxItem.title}');
                          }
                        },
                      ),
                    ),
                  ).toList(),
                  const SizedBox(height: 20),

                  // News & Updates Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'New & updates',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const NewsScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'view all',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // News Articles (show only 2)
                  ...MockNewsData.getNewsArticles().take(2).map((article) => 
                    Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: NewsArticleWidget(
                        article: article,
                        onTap: () {
                          print('Article tapped: ${article.title}');
                        },
                      ),
                    ),
                  ).toList(),
                  const SizedBox(height: 100), // Space for bottom navigation
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationWidget(
        currentIndex: 0,
        onTap: (index) {
          _handleBottomNavigation(context, index);
        },
      ),
    );
  }

  void _handleBottomNavigation(BuildContext context, int index) {
    switch (index) {
      case 0:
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
