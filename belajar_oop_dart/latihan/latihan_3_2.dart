// AppConfig menggunakan Singleton Factory
class AppConfig {
  static AppConfig? _instance;
  final String appName;

  AppConfig._internal(this.appName) {
    print('Config diinisialisasika.');
  }

  factory AppConfig({required String appName}) {
    _instance ??= AppConfig._internal(appName);
    return _instance!;
  }
}

// ArticleModel dengan factory fromJson
class ArticleModel {
  final String title;
  final String content;

  ArticleModel({required this.title, required this.content});

  factory ArticleModel.fromJson(Map json) {
    return ArticleModel(
      title: json['title'] ?? '',
      content: json['content'] ?? '',
    );
  }
}

void main() {
  // Uji AppConfig Singleton
  var config1 = AppConfig(appName: 'Belajar Dart 3');
  var config2 = AppConfig(appName: 'Akan diabaikan');
  print('Apakah config 1 dan 2 identik? ${identical(config1, config2)}');

  // Uji ArticleModel
  var article = ArticleModel.fromJson({
    'title': 'Belajar Dart 3',
    'content': 'Dart 3 adalah versi terbaru dari bahasa Dart.'
  });
  print('Judul Artikel: ${article.title}');
}
