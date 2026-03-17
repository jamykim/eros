import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String brand;
  final String name;
  final String price;
  final bool isFavorite;

  const ProductCard({
    Key? key,
    required this.imageUrl,
    required this.brand,
    required this.name,
    required this.price,
    this.isFavorite = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140, // 카드의 고정 너비
      margin: const EdgeInsets.only(right: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. 상품 이미지 및 찜하기 하트
          Stack(
            children: [
              Container(
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                // 나중에 실제 이미지 네트워크 로직으로 변경될 부분
                child: Center(
                  child: Icon(
                    Icons.shopping_bag,
                    size: 40,
                    color: Colors.grey.shade300,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? const Color(0xFFD95C14) : Colors.grey,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // 2. 브랜드명
          Text(
            brand,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),

          // 3. 상품명 (길면 2줄까지만 보여주고 ... 처리)
          Text(
            name,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),

          // 4. 가격
          Text(
            price,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
