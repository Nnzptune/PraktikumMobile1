import 'package:flutter/material.dart';
// Ganti dengan path ke file-file halaman Anda
import 'package:praktikum/homePage.dart';
import 'package:praktikum/secondPage.dart';
import 'package:praktikum/ProfilePage.dart';
import 'package:praktikum/postListScreen.dart';

class MainNavigator extends StatefulWidget {
  final int initialIndex;

  const MainNavigator({super.key, this.initialIndex = 0});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = <Widget>[
    const HomePage(),
    const SecondPage(),
    const ProfilePage(),
    const PostListScreen(),
  ];

  final List<String> _pageTitles = <String>[
    'Halaman Utama',
    'Halaman Kedua',
    'Profil Pengguna',
    'Post CRUD',
  ];

  @override
  void initState() {
    super.initState();
    // 2. Inisialisasi _selectedIndex menggunakan initialIndex dari widget
    _selectedIndex = widget.initialIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _pageTitles[_selectedIndex],
          style: const TextStyle(color: Colors.white), // Judul putih
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Info'),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_alt),
            label: 'Profil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: 'Post CRUD',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}