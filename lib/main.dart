import 'package:flutter/material.dart';
import 'package:flutter_application_news/pages/tabs_pages.dart';
import 'package:flutter_application_news/services/news_service.dart';
import 'package:flutter_application_news/services/news_sport_service.dart';
import 'package:flutter_application_news/services/news_tech_service.dart';
import 'package:flutter_application_news/theme/tema.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NewsService()),
        ChangeNotifierProvider(create: (_) => NewsTechService()),
        ChangeNotifierProvider(create: (_) => NewsSportService()),
      ],
      child: MaterialApp(title: 'News', home: TabsPages(), theme: miTemaDark),
    );
  }
}
