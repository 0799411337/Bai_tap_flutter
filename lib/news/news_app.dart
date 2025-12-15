import 'package:flutter/material.dart';
import 'news_list_page.dart';

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter News',
      home: const NewsListPage(),
    );
  }
}
