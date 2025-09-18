import 'package:flutter/material.dart';
import 'package:flutter_application_news/services/news_tech_service.dart';
import 'package:flutter_application_news/widgets/lista_notificias.dart';
import 'package:provider/provider.dart';

class TabTechPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _TabTechPageState();
}

class _TabTechPageState extends State<TabTechPage>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    final headlines = Provider.of<NewsTechService>(context).headlines;

    return Scaffold(
      body: (headlines.isEmpty)
          ? Center(child: CircularProgressIndicator())
          : ListaNoticias(headlines),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
