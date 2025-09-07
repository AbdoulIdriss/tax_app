import '../models/news_article.dart';

class MockNewsData {
  static List<NewsArticle> getNewsArticles() {
    return [
      NewsArticle(
        id: '1',
        title: 'New Tax Law Warrants Personal Infos',
        date: '22-03-2025',
        content: 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\', making it look like readable English.',
        tags: ['urgent', 'For you'],
        isUrgent: true,
        isForYou: true,
      ),
      NewsArticle(
        id: '2',
        title: 'Tax Filing Deadline Extended for 2024',
        date: '20-03-2025',
        content: 'The government has announced an extension of the tax filing deadline for the 2024 tax year. This extension provides taxpayers with additional time to gather necessary documentation and complete their tax returns accurately.',
        tags: ['deadline', 'extension'],
        isUrgent: false,
        isForYou: true,
      ),
      NewsArticle(
        id: '3',
        title: 'Digital Tax Platform Updates',
        date: '18-03-2025',
        content: 'Our digital tax platform has been updated with new features to make tax filing easier and more efficient. Users can now access enhanced security features and improved user interface.',
        tags: ['platform', 'update'],
        isUrgent: false,
        isForYou: false,
      ),
      NewsArticle(
        id: '4',
        title: 'Tax Deduction Changes for Small Businesses',
        date: '15-03-2025',
        content: 'Small business owners should be aware of recent changes to tax deduction rules. These changes may affect your 2024 tax return and future tax planning strategies.',
        tags: ['business', 'deduction'],
        isUrgent: true,
        isForYou: false,
      ),
      NewsArticle(
        id: '5',
        title: 'Annual Tax Education Seminar',
        date: '12-03-2025',
        content: 'Join us for our annual tax education seminar where experts will discuss the latest tax laws, filing tips, and answer your questions about tax compliance.',
        tags: ['education', 'seminar'],
        isUrgent: false,
        isForYou: true,
      ),
    ];
  }
}
