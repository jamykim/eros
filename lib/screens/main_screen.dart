import 'package:flutter/material.dart';
import 'home_screen.dart'; // 곧 만들 홈 화면

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // 각 탭에 연결될 화면들
  final List<Widget> _pages = [
    HomeScreen(),
    const Center(child: Text('검색 화면')),
    const Center(child: Text('찜 화면')),
    const Center(child: Text('내명품팔기 화면')),
    const Center(child: Text('마이포켓 화면')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // 4개 이상일 때 애니메이션 방지
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF003A2B), // Eros 메인 컬러
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: '홈'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: '검색'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: '찜',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on_outlined),
            label: '내명품팔기',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: '마이포켓',
          ),
        ],
      ),
    );
  }
}
