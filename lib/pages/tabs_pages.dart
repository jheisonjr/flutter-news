import 'package:flutter/material.dart';
import 'package:flutter_application_news/pages/tab1_page.dart';
import 'package:flutter_application_news/pages/tab_sports_page.dart';
import 'package:flutter_application_news/pages/tab_tech_page.dart';
import 'package:provider/provider.dart';

class TabsPages extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => _NavegacionModel(),
      child: Scaffold(body: _Paginas(), bottomNavigationBar: _Navegacion()),
    );
  }
}

class _Navegacion extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final navegacionModel = Provider.of<_NavegacionModel>(context);

    return BottomNavigationBar(
      currentIndex: navegacionModel.paginaActual,
      onTap: (index) => navegacionModel.paginaActual = index,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'News'),
        BottomNavigationBarItem(icon: Icon(Icons.computer), label: 'Tech'),
        BottomNavigationBarItem(icon: Icon(Icons.sports), label: 'Sports'),
      ],
    );
  }
}

class _Paginas extends StatelessWidget {
  const _Paginas({super.key});

  @override
  Widget build(BuildContext context) {
    final navegacionModel = Provider.of<_NavegacionModel>(context);

    return PageView(
      controller: navegacionModel.pageController,
      physics: NeverScrollableScrollPhysics(),
      children: [Tab1Page(), TabTechPage(), TabSportsPage()],
    );
  }
}

class _NavegacionModel with ChangeNotifier {
  int _paginaActual = 0;

  final PageController _pageController = PageController();

  int get paginaActual => this._paginaActual;

  PageController get pageController => this._pageController;

  set paginaActual(int valor) {
    this._paginaActual = valor;
    this.pageController.animateToPage(
      valor,
      duration: Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  }
}
