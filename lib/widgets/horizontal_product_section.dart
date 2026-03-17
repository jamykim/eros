import 'package:flutter/material.dart';
import 'product_card.dart';

class HorizontalProductSection extends StatelessWidget {
  final String subTitle;
  final String mainTitle;
  final String count;
  final List<Map<String, dynamic>> products;
  final VoidCallback? onTitleTap; // 👉 터치 이벤트를 받을 함수 추가

  const HorizontalProductSection({
    Key? key,
    required this.subTitle,
    required this.mainTitle,
    required this.count,
    required this.products,
    this.onTitleTap, // 👉 생성자에 추가
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 상단 타이틀 영역 (여기를 누르면 이동하도록 GestureDetector 적용)
        GestureDetector(
          onTap: onTitleTap, // 👉 터치 시 주입받은 함수 실행
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subTitle,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      mainTitle,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF003A2B),
                        height: 1.1,
                        fontFamily: 'Serif',
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          count,
                          style: const TextStyle(
                            fontSize: 24,
                            color: Color(0xFFB5937B),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          '개',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: Colors.grey,
                        ), // 👉 이동 가능하다는 시각적 힌트 추가
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // 가로 스크롤 상품 리스트 영역
        SizedBox(
          height: 240, // 이미지(140) + 텍스트 영역을 포함할 수 있는 넉넉한 높이
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCard(
                imageUrl: product['imageUrl'] ?? '',
                brand: product['brand'] ?? '브랜드 미상',
                name: product['name'] ?? '상품명',
                price: product['price'] ?? '가격 미정',
                isFavorite: product['isFavorite'] ?? false,
              );
            },
          ),
        ),
      ],
    );
  }
}
