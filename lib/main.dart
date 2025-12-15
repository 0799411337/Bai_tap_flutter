import 'package:flutter/material.dart';
import 'dummy_login_app.dart';  
import 'package:flutter/material.dart';
import 'news/news_app.dart';
void main() {
   runApp(const NewsApp());
}

class ProductApp extends StatelessWidget {
  const ProductApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProductHomePage(),
    );
  }
}

class ProductHomePage extends StatelessWidget {
  const ProductHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // DANH SÁCH SẢN PHẨM DÙNG ẢNH LOCAL
    final products = [
      Product(
        name: "Áo hoodie nam màu xanh",
        price: 109.95,
        rating: 3.9,
        reviews: 120,
        image: "assets/images/ao_1.png",
      ),
      Product(
        name: "Áo thun cổ raglan",
        price: 22.30,
        rating: 4.1,
        reviews: 259,
        image: "assets/images/ao_2.png",
      ),
      Product(
        name: "Áo khoác beige nam",
        price: 55.99,
        rating: 4.7,
        reviews: 500,
        image: "assets/images/ao_3.png",
      ),
      Product(
        name: "Vòng tay nạm đá thời trang",
        price: 15.99,
        rating: 4.3,
        reviews: 230,
        image: "assets/images/vongtay_1.png", // dùng tạm vì bạn không có áo 4
      ),
      Product(
        name: "Cặp thời trang ",
        price: 29.99,
        rating: 4.4,
        reviews: 160,
        image: "assets/images/cap.png",
      ),
      Product(
        name: "Nhẫn bạc nữ cao cấp",
        price: 695.00,
        rating: 4.6,
        reviews: 400,
        image: "assets/images/nhan_1.png",
      ),
      Product(
        name: "Nhẫn vàng hồng sang trọng",
        price: 168.00,
        rating: 3.9,
        reviews: 70,
        image: "assets/images/nhan_2.png",
      ),
      Product(
        name: "Vòng tay bản to thời trang",
        price: 299.00,
        rating: 4.8,
        reviews: 280,
        image: "assets/images/vong_tay_2.png",
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7EBFF), // màu nền tím nhạt giống hình bạn gửi
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7EBFF),
        elevation: 0,
        title: const Text(
          "Danh sách sản phẩm",
          style: TextStyle(color: Colors.black, fontSize: 20),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,      // 2 cột
            childAspectRatio: 0.63, // giống giao diện bạn gửi
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return ProductCard(product: products[index]);
          },
        ),
      ),
    );
  }
}

class Product {
  final String name;
  final double price;
  final double rating;
  final int reviews;
  final String image;

  Product({
    required this.name,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.image,
  });
}

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh sản phẩm
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                product.image,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            // Nội dung
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // tên sản phẩm
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // giá sản phẩm
                  Text(
                    "\$${product.price}",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // rating
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        product.rating.toString(),
                        style: const TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "|  ${product.reviews}",
                        style: const TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
