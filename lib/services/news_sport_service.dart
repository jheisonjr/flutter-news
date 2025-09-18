import 'package:flutter/cupertino.dart';
import 'package:flutter_application_news/models/news_models.dart';
import 'package:http/http.dart' as http;

final _URL_NEWS = "https://newsapi.org/v2/";
final _APIKEY = "5a1e225c9bf0419da253ddb80bc18b07";

class NewsSportService with ChangeNotifier {
  List<Article> headlines = [];

  NewsSportService() {
    getTopHeadlinesBySports();
  }

  Future<void> getTopHeadlinesBySports() async {
    final url = Uri.parse(
      '$_URL_NEWS/top-headlines?country=us&category=sports&apiKey=$_APIKEY',
    );

    try {
      final res = await http.get(url);

      if (res.statusCode == 200) {
        final newsRes = reqResListadoFromJson(res.body);
        this.headlines.addAll(newsRes.articles);
        notifyListeners();
      } else {
        print("Error al cargar las noticias ${res.statusCode}");
      }
    } catch (e) {
      print("Exception al cargar noticias: $e");
    }
  }
}
