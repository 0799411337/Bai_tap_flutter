import 'package:flutter/material.dart';
import 'news_data.dart';
import 'news_detail_page.dart';

class NewsListPage extends StatelessWidget {
  const NewsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tin tức')),
      body: ListView.builder(
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          final news = newsList[index];

          return ListTile(
            leading: Image.network(
              news.image,
              width: 60,
              fit: BoxFit.cover,
            ),
            title: Text(
              news.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              news.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => NewsDetailPage(news: news),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
