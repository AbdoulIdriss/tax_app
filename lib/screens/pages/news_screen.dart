import 'package:flutter/material.dart';
import '../../models/mock_news_data.dart';
import '../../widgets/news_article_widget.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final newsArticles = MockNewsData.getNewsArticles();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black12,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black87,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'News & Updates',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Latest Tax News & Updates',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Stay informed with the latest tax regulations and updates',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 24),

            // All News Articles
            ...newsArticles.map((article) => 
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: NewsArticleWidget(
                  article: article,
                  onTap: () {
                    print('Article tapped: ${article.title}');
                    // You can add navigation to article detail screen here
                  },
                ),
              ),
            ).toList(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
