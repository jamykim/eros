import 'package:flutter/material.dart';
import '../widgets/brand_circle_list.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/product_card.dart'; // 이전에 만든 상품 카드

class CategoryScreen extends StatelessWidget {
  final String pageTitle; // 예: '가격인하', '미사용신품'

  const CategoryScreen({Key? key, required this.pageTitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 1. 상단 앱바 (뒤로가기, 타이틀, 아이콘)
            SliverAppBar(
              floating: true,
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
              title: Text(
                pageTitle,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.home_outlined, color: Colors.black),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.search, color: Colors.black),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.share_outlined, color: Colors.black),
                  onPressed: () {},
                ),
              ],
            ),

            // 2. 공통 컴포넌트 및 필터 영역 (SliverToBoxAdapter로 감싸기)
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 상단 배너 디자인 (옵션)
                  _buildHeaderBanner(pageTitle),

                  // 대표 브랜드 가로 스크롤 (공통 위젯)
                  const BrandCircleList(),

                  // 카테고리 필터바 (공통 위젯)
                  const CategoryFilterBar(),

                  // 총 건수 및 정렬 필터
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 10.0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '총 9,352건',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Row(
                          children: const [
                            Text(
                              '최근 가격조정순',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                              ),
                            ),
                            Icon(Icons.arrow_drop_down, size: 20),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 3. 상품 그리드 리스트 (2열 배치)
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2열
                  mainAxisSpacing: 20.0,
                  crossAxisSpacing: 12.0,
                  childAspectRatio: 0.65, // 상품 카드의 가로세로 비율 조절
                ),
                delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                    // 실제로는 백엔드에서 받은 데이터 리스트를 매핑
                    return ProductCard(
                      imageUrl: '',
                      brand: index % 2 == 0 ? 'Hermes' : 'Christian Dior',
                      name: index % 2 == 0
                          ? '에르메스 반소매 원피스 SIZE 55'
                          : '크리스찬 디올 북 토트백',
                      price: index % 2 == 0 ? '711,000원' : '945,000원',
                    );
                  },
                  childCount: 10, // 임시로 10개만 렌더링 (나중에 무한스크롤 적용)
                ),
              ),
            ),

            // 하단 여백
            const SliverToBoxAdapter(child: SizedBox(height: 50)),
          ],
        ),
      ),
    );
  }

  // 상단 타이틀 배너 영역 (임시 구현)
  Widget _buildHeaderBanner(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      color: const Color(0xFFC0A99A), // 가격인하 탭의 브라운 톤
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '구구스가 제안하는',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Text(
            title == '가격인하' ? 'PRICE DOWN' : title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              fontFamily: 'Serif',
            ),
          ),
        ],
      ),
    );
  }
}
