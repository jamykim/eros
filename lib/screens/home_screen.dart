import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../widgets/horizontal_product_section.dart';
import '../screens/category_screen.dart'; // 카테고리 상세 화면 임포트

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5, // 탭 개수
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              // 1. 상단 앱바 (로고 및 아이콘)
              SliverAppBar(
                floating: true,
                backgroundColor: Colors.white,
                elevation: 0,
                title: const Text(
                  'EROS',
                  style: TextStyle(
                    color: Color(0xFF003A2B),
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Serif',
                    fontSize: 24,
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.search, color: Colors.black),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.notifications_none,
                      color: Colors.black,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),

              // 2. 스티키 탭바 (스크롤 시 상단 고정)
              SliverPersistentHeader(
                pinned: true,
                delegate: _StickyTabBarDelegate(
                  const TabBar(
                    isScrollable: true,
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Colors.black,
                    tabs: [
                      Tab(text: '업데이트'),
                      Tab(text: '가격인하'),
                      Tab(text: '미사용신품'),
                      Tab(text: 'HOT'),
                      Tab(text: '기획전'),
                    ],
                  ),
                ),
              ),

              // 3. 본문 컨텐츠 (Hero 배너, 카테고리, 브랜드 섹션 등)
              SliverList(
                delegate: SliverChildListDelegate([
                  _buildPlaceholderBanner(),
                  const SizedBox(height: 20),
                  _buildPlaceholderCategories(),
                  const SizedBox(height: 10),
                  _buildBrandIcons(),
                  const SizedBox(height: 20),
                  _buildQuickMenu(),
                  const SizedBox(height: 40),

                  // 🚀 컴포넌트를 활용하여 'NEW UPDATE' 섹션 조립
                  HorizontalProductSection(
                    subTitle: '구구스가 제안하는',
                    mainTitle: 'PRICE\nDOWN',
                    count: '999+',
                    onTitleTap: () {
                      // 👉 타이틀 클릭 시 CategoryScreen으로 화면 이동
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const CategoryScreen(pageTitle: '가격인하'),
                        ),
                      );
                    },
                    products: [
                      // 더미 데이터
                      {
                        'brand': 'Chanel',
                        'name': '클래식 미디움 플랩백',
                        'price': '12,500,000원',
                        'isFavorite': false,
                      },
                      {
                        'brand': 'Hermes',
                        'name': '버킨 25 토고',
                        'price': '29,000,000원',
                        'isFavorite': true,
                      },
                      {
                        'brand': 'Rolex',
                        'name': '데이트저스트 36',
                        'price': '15,200,000원',
                        'isFavorite': false,
                      },
                      {
                        'brand': 'Louis Vuitton',
                        'name': '알마 BB',
                        'price': '2,300,000원',
                        'isFavorite': false,
                      },
                    ],
                  ),

                  const SizedBox(height: 40),

                  // 🚀 동일한 컴포넌트로 'PRICE DOWN' 섹션 10초만에 추가!
                  HorizontalProductSection(
                    subTitle: '구구스가 제안하는',
                    mainTitle: 'PRICE\nDOWN',
                    count: '999+',
                    products: [
                      {
                        'brand': 'Dior',
                        'name': '레이디 디올 미니',
                        'price': '6,500,000원',
                        'isFavorite': true,
                      },
                      {
                        'brand': 'Cartier',
                        'name': '탱크 머스트 워치',
                        'price': '4,100,000원',
                        'isFavorite': false,
                      },
                      {
                        'brand': 'Chanel',
                        'name': '보이 샤넬 스몰',
                        'price': '7,800,000원',
                        'isFavorite': false,
                      },
                    ],
                  ),

                  const SizedBox(height: 100), // 스크롤 여유 공간
                ]),
              ),
            ], // <-- CustomScrollView의 slivers 배열 닫기
          ), // <-- CustomScrollView 닫기
        ), // <-- SafeArea 닫기
      ), // <-- Scaffold 닫기
    ); // <-- DefaultTabController 닫기
  }

  // --- 여기서부터는 HomeScreen 클래스 내부의 메서드들입니다 ---

  // 1. 배너 영역
  Widget _buildPlaceholderBanner() {
    final List<String> imgList = [
      'https://via.placeholder.com/600x400/808080/FFFFFF?text=Banner+1',
      'https://via.placeholder.com/600x400/505050/FFFFFF?text=Banner+2',
      'https://via.placeholder.com/600x400/303030/FFFFFF?text=Banner+3',
    ];

    return Stack(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 400.0,
            viewportFraction: 1.0,
            autoPlay: true,
          ),
          items: imgList
              .map(
                (item) => Center(
                  child: Image.network(
                    item,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              )
              .toList(),
        ),
        Positioned(
          bottom: 30,
          left: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                '첫인상을 완성하는\n학부모 상담룩',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '단정하고 세련된 하이엔드 의류·신발·가방',
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // 2. 원형 카테고리 영역
  Widget _buildPlaceholderCategories() {
    final List<Map<String, dynamic>> categories = [
      {'icon': Icons.shopping_bag_outlined, 'name': '가방'},
      {'icon': Icons.watch_outlined, 'name': '시계'},
      {'icon': Icons.diamond_outlined, 'name': '주얼리'},
      {'icon': Icons.checkroom_outlined, 'name': '의류'},
      {'icon': Icons.roller_skating_outlined, 'name': '신발'},
      {'icon': Icons.star_border_outlined, 'name': '액세서리'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: SizedBox(
        height: 100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      categories[index]['icon'],
                      color: Colors.black87,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    categories[index]['name'],
                    style: const TextStyle(fontSize: 12, color: Colors.black87),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // 3. 브랜드 로고 영역 (에르메스, 샤넬 등)
  Widget _buildBrandIcons() {
    final List<Map<String, String>> brands = [
      {'name': '에르메스', 'logo': 'H'},
      {'name': '샤넬', 'logo': 'C'},
      {'name': '루이비통', 'logo': 'LV'},
      {'name': '롤렉스', 'logo': 'R'},
      {'name': '까르띠에', 'logo': 'CT'},
      {'name': '전체보기', 'logo': 'ALL'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: brands.map((brand) {
          bool isAll = brand['name'] == '전체보기';
          return Column(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isAll ? const Color(0xFF003A2B) : Colors.white,
                  border: isAll
                      ? null
                      : Border.all(color: Colors.grey.shade300),
                ),
                alignment: Alignment.center,
                child: Text(
                  brand['logo']!,
                  style: TextStyle(
                    color: isAll ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                brand['name']!,
                style: const TextStyle(fontSize: 11, color: Colors.black87),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // 4. 빠른 메뉴 영역 (보고 구매, 기획전 등)
  Widget _buildQuickMenu() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Expanded(
            child: _buildQuickMenuButton(
              '보고 구매',
              const Color(0xFF003A2B),
              Colors.white,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildQuickMenuButton(
              '기획전',
              const Color(0xFFD6C5B3),
              Colors.black87,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildQuickMenuButton(
              '출장 방문',
              const Color(0xFF555555),
              Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // 빠른 메뉴 버튼 공통 디자인 위젯
  Widget _buildQuickMenuButton(String title, Color bgColor, Color textColor) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
      ),
    );
  }
} // <--- 여기가 HomeScreen 클래스의 끝입니다!

// --- 여기서부터는 HomeScreen 바깥에 선언되는 별도의 클래스들입니다 ---

// 스티키 탭바를 위한 델리게이트
class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _StickyTabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: Colors.white, child: tabBar);
  }

  @override
  bool shouldRebuild(_StickyTabBarDelegate oldDelegate) {
    return tabBar != oldDelegate.tabBar;
  }
}

// 날짜 탭 위젯 (오늘, 03월 16일 등) - 누락되었던 클래스 추가!
class _DateTab extends StatelessWidget {
  final String text;
  final bool isSelected;

  const _DateTab({required this.text, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 20),
      decoration: isSelected
          ? const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Color(0xFF003A2B), width: 2),
              ),
            )
          : null,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? const Color(0xFF003A2B) : Colors.grey,
        ),
      ),
    );
  }
}
