import 'package:flutter/material.dart';

class CategoryFilterBar extends StatelessWidget {
  const CategoryFilterBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 1. 드롭다운 필터 버튼들 (가로 스크롤)
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              _buildFilterChip('카테고리'),
              _buildFilterChip('브랜드'),
              _buildFilterChip('등급'),
              _buildFilterChip('보유매장'),
              _buildFilterChip('가격'),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // 2. 토글 스위치 및 뷰 모드 아이콘
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _buildToggleSwitch('거래 진행중 제외', false),
                  const SizedBox(width: 12),
                  _buildToggleSwitch('보고구매 가능', false),
                ],
              ),
              const Icon(
                Icons.format_list_bulleted,
                color: Colors.grey,
              ), // 리스트/그리드 뷰 전환 아이콘
            ],
          ),
        ),

        const SizedBox(height: 10),
        const Divider(color: Color(0xFFEEEEEE), thickness: 1), // 하단 구분선
      ],
    );
  }

  // 드롭다운 형태의 칩 버튼 위젯
  Widget _buildFilterChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8.0),
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey),
        ],
      ),
    );
  }

  // 텍스트가 포함된 가짜 토글 스위치 위젯 (UI만)
  Widget _buildToggleSwitch(String label, bool isOn) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 20,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isOn ? const Color(0xFF003A2B) : Colors.grey.shade300,
          ),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 200),
            alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 16,
              height: 16,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}
