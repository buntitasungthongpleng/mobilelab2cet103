import 'package:flutter/material.dart';
import '../models/book.dart';

class DetailPage extends StatelessWidget {
  final Book book;
  const DetailPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(book.imageUrl,
                  height: 200, fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),
            Text("ชื่อหนังสือ: ${book.title}",
                style: const TextStyle(fontSize: 18)),
            Text("ผู้แต่ง: ${book.author}", style: const TextStyle(fontSize: 16)),
            Text("ประเภท: ${book.category}",
                style: const TextStyle(fontSize: 16)),
            Text("ราคา: ${book.price} บาท",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("เพิ่มเข้าตะกร้าเรียบร้อย")),
                  );
                },
                icon: const Icon(Icons.shopping_cart),
                label: const Text("ซื้อหนังสือ"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
