import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Danh sách sản phẩm',
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: 'Roboto',
        primaryColor: const Color(0xFF1E88E5),
        scaffoldBackgroundColor: const Color(0xFFF4F5F7),
      ),
      home: const ProductListPage(),
    );
  }
}

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = _sampleProducts;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),
            // Thanh tiêu đề xanh như ảnh
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Container(
                width: double.infinity,
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E88E5),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'DANH SÁCH SẢN PHẨM',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: .5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Lưới 2 cột
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  // Tỉ lệ để bố cục giống ảnh (ảnh cao, text nhiều)
                  childAspectRatio: .72,
                ),
                itemCount: products.length,
                itemBuilder: (context, i) => ProductCard(item: products[i]),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product item;
  const ProductCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.6,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ảnh sản phẩm
          AspectRatio(
            aspectRatio: 16 / 11.5,
            child: Image.network(
              item.image,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFFE9EBEF),
                child: const Icon(Icons.image, size: 40, color: Colors.black38),
              ),
            ),
          ),
          // Nội dung
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tên 2 dòng, giống ảnh
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Badge HOT DEAL & JTRA
                  Row(
                    children: [
                      _badge('HOT DEAL', const Color(0xFFFF5722)),
                      const SizedBox(width: 6),
                      _badge('JTRA', const Color(0xFF1565C0)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // Rating
                  Row(
                    children: [
                      Icon(Icons.star_rounded,
                          size: 16, color: Colors.amber.shade600),
                      const SizedBox(width: 3),
                      Text(
                        item.rating.toStringAsFixed(1),
                        style: const TextStyle(
                            fontSize: 12.2, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  // Giá + Views
                  Row(
                    children: [
                      Text(
                        _formatVnd(item.price),
                        style: const TextStyle(
                          color: Color(0xFFD32F2F),
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.remove_red_eye,
                          size: 14, color: Colors.black45),
                      const SizedBox(width: 4),
                      Text(
                        _formatViews(item.views),
                        style: const TextStyle(
                          fontSize: 11.8,
                          color: Colors.black54,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9.8,
          fontWeight: FontWeight.w700,
          letterSpacing: .2,
        ),
      ),
    );
  }
}

// ====== Model + mock data ======
class Product {
  final String title;
  final String image;
  final double rating;
  final int price; // VND
  final int views;

  Product(
      {required this.title,
        required this.image,
        required this.rating,
        required this.price,
        required this.views});
}

final _sampleProducts = <Product>[
  Product(
    title:
    'Ví nam mini dựng thẻ VS22 chất da Saffiano bền đẹp chống xước',
    image: 'https://down-vn.img.susercontent.com/file/4505166c7e6f3ae60f53f3809ebfe627',
    rating: 4.0,
    price: 255000,
    views: 12000,
  ),
  Product(
    title:
    'Túi đeo chéo LEACAT polyester chống thấm nước thời trang công sở',
    image:
    'https://images.unsplash.com/photo-1520975916090-3105956dac38?q=80&w=800',
    rating: 5.0,
    price: 315000,
    views: 1300,
  ),
  Product(
    title:
    'Phin cafe Trung Nguyên – Phin nhôm cán nhám cao cấp',
    image:
    'https://images.unsplash.com/photo-1517705008128-361805f42e86?q=80&w=800',
    rating: 4.5,
    price: 28000,
    views: 12200,
  ),
  Product(
    title:
    'Ví da cầm tay mềm mại cỡ lớn thiết kế thời trang cho nam',
    image:
    'https://images.unsplash.com/photo-1618354691459-8e1c7a9ff61e?q=80&w=800',
    rating: 5.0,
    price: 610000,
    views: 56,
  ),
  Product(
    title: 'Guốc đế cao dễ đi, quai mềm thoáng chân',
    image:
    'https://images.unsplash.com/photo-1582582621955-99d3ea5a45cd?q=80&w=800',
    rating: 4.2,
    price: 189000,
    views: 5400,
  ),
  Product(
    title: 'Tai nghe TWS M10 pin trâu, hộp sạc hiển thị LED',
    image:
    'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?q=80&w=800',
    rating: 4.8,
    price: 99000,
    views: 8300,
  ),
];

// ====== helpers ======
String _formatVnd(int vnd) {
  final s = vnd.toString();
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    final fromEnd = s.length - i;
    buf.write(s[i]);
    if (fromEnd > 1 && fromEnd % 3 == 1) buf.write('.');
  }
  return '$buf VND';
}

String _formatViews(int views) {
  if (views >= 1000000) {
    return '${(views / 1000000).toStringAsFixed(1)}M views';
  } else if (views >= 1000) {
    return '${(views / 1000).toStringAsFixed(1)}k views';
  }
  return '$views views';
}