class News {
  final String title;
  final String description;
  final String image;
  final String url;

  News({
    required this.title,
    required this.description,
    required this.image,
    required this.url,
  });
}

final List<News> newsList = [
  News(
    title: 'Millie Bobby Brown Says She Always Felt Safe',
    description: 'Millie Bobby Brown felt protected on set with David Harbour.',
    image: 'https://i.imgur.com/2yaf2wb.jpg',
    url: 'https://www.tmz.com/2025/11/29/millie-bobby-brown-david-harbour/',
  ),
  News(
    title: 'Nick Saban makes pick for 2025 Iron Bowl',
    description: 'Nick Saban predicts Iron Bowl result.',
    image: 'https://i.imgur.com/8RKXAIV.jpg',
    url: 'https://247sports.com',
  ),
];
