import 'package:diplom/widgets/info_product/info_product_widget.dart';
import 'package:flutter/material.dart';

class MainScreenWidget extends StatefulWidget {
  const MainScreenWidget({super.key});

  @override
  State<MainScreenWidget> createState() => _MainScreenWidgetState();
}

class _MainScreenWidgetState extends State<MainScreenWidget> {
  static const List<Widget> _widgetOptions = <Widget>[
    Text('Новости'),
    Text('Фильмы'),
    InfoProductWidget(),
  ];
  int _selectedTab = 0;
  void _onSelectedTab(int index) {
    if (_selectedTab == index) return;
    _selectedTab = index;
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Yosef'),),
      body: Center(
        child: _widgetOptions[_selectedTab],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper_rounded),
            label: 'Новости'),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: 'что-то там'),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'О приложении'),
        ],
        onTap: _onSelectedTab,)
    );
  }
}