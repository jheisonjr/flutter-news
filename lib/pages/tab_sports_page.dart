import 'package:flutter/material.dart';
import 'package:flutter_application_news/services/news_sport_service.dart';
import 'package:flutter_application_news/widgets/lista_notificias.dart';
import 'package:provider/provider.dart';

class TabSportsPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _TabSportsPageState();
}

class _TabSportsPageState extends State<TabSportsPage>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    final headlines = Provider.of<NewsSportService>(context).headlines;

    return Scaffold(
      body: (headlines.isEmpty)
          ? Center(child: CircularProgressIndicator())
          : ListaNoticias(headlines),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
