import 'package:flutter/material.dart';

class BrandCircleList extends StatelessWidget {
  const BrandCircleList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 팩트: 상태 관리가 필요하다면 나중에 이 데이터를 외부에서 주입받게 바꿉니다.
    final List<Map<String, String>> brands = [
      {'name': '에르메스', 'logo': 'H'},
      {'name': '샤넬', 'logo': 'C'},
      {'name': '까르띠에', 'logo': 'CT'},
      {'name': '롤렉스', 'logo': 'R'},
      {'name': '루이비통', 'logo': 'LV'},
      {'name': '불가리', 'logo': 'B'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                '대표 브랜드',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              Text('더보기', style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            itemCount: brands.length,
            itemBuilder: (context, index) {
              final brand = brands[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      alignment: Alignment.center,
                      // 로고 이미지가 들어가야 할 자리
                      child: Text(
                        brand['logo']!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(brand['name']!, style: const TextStyle(fontSize: 12)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
