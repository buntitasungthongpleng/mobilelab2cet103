import 'package:flutter/material.dart';
import '../models/book.dart';
import 'insert_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Book> books = [
    Book(
      title: "บ้านร้อยดอกไม้",
      author: "ปาริชาติ",
      category: "นิยาย",
      price: 332,
      imageUrl:
          "https://amarinbooks.com/wp-content/uploads/2018/05/p-baanroi-01-247x296.png",
    ),
    Book(
      title: "เร้นรักบุปผาหยก",
      author: "ศรัณย์พัชญ์",
      category: "นิยาย",
      price: 256,
      imageUrl:
          "https://amarinbooks.com/wp-content/uploads/2017/10/%E0%B9%80%E0%B8%A3%E0%B9%89%E0%B8%99%E0%B8%A3%E0%B8%B1%E0%B8%81%E0%B8%9A-01-247x296.png",
    ),
    Book(
      title: "ธี่หยด",
      author: "กฤตานนท์",
      category: "นิยาย",
      price: 355,
      imageUrl:
          "https://amarinbooks.com/wp-content/uploads/2017/06/%E0%B8%98%E0%B8%B5%E0%B9%88%E0%B8%AB%E0%B8%A2%E0%B8%94-247x296.png",
    ),
    Book(
      title: "ภาษาพาที",
      author: "ดร.สมศักดิ์ อัมพรวิสิทธิ์โสภา และคณะ",
      category: "วิชาการ",
      price: 345,
      imageUrl:
          "https://online.pubhtml5.com/osfx/kgqc/files/large/1.jpg",
    ),
    Book(
      title: "คณิตศาสตร์ม.6",
      author: "ศ.ดร.จุฑามาศ สุวรรณนาเวศ",
      category: "วิชาการ",
      price: 450,
      imageUrl:
          "https://online.pubhtml5.com/zdig/zrqj/files/large/1.jpg",
    ),
    Book(
      title: "ศิลปะม.5",
      author: "จีรพันธ์ สมประสงค์",
      category: "วิชาการ",
      price: 399,
      imageUrl:
          "https://www.maceducation.com/wp-content/uploads/2018/11/2504305130-cover-1.jpg",
    ),
     Book(
      title: "การเขียนโปรแกรมด้วยPython",
      author: "ดร.จารุวรรณ บุญนาค",
      category: "วิชาการ",
      price: 560,
      imageUrl:
          "https://api.chulabook.com/images/pid-148910.jpg",
    ),
    Book(
      title: "คู่มือการเขียนโปรแกรมภาษาC",
      author: "ธีรวัฒน์ ประกอบผล",
      category: "วิชาการ",
      price: 215,
      imageUrl:
          "https://api.chulabook.com/images/pid-14470.JPG",
    ),
    Book(
      title: "ภาษาอังกฤษป.2",
      author: "กุศยา แสงเดช และคณะ",
      category: "วิชาการ",
      price: 36,
      imageUrl:
          "https://api.chulabook.com/images/pid-14470.JPG",
    ),
    Book(
      title: "อาเซียนศึกษา (Asean Studies)",
      author: "อ.สัจจาวุฒิ รอดสำราญ และอ.สุชาดา วราหพันธ์",
      category: "วิชาการ",
      price: 97,
      imageUrl:
          "https://aimphan.co.th/wp-content/uploads/2020/09/Pok_%E0%B8%AD%E0%B8%B2%E0%B9%80%E0%B8%8B%E0%B8%B5%E0%B8%A2%E0%B8%99_V2563-scaled.jpg",
    ),
    Book(
      title: "อาเซียนศึกษา (Asean Studies)",
      author: " ยิม ชาง โฮ (Yim Chang-ho), อีบงกี (Lee Bong Gi), และ ยัง แท-ซู (YANG, TAE-SOO)",
      category: "การ์ตูน",
      price: 105,
      imageUrl:
          "https://platform-api.nanmeebooks.com/uploads/images/image-1726037678490-sm.jpg",
    ),
  ];

  void _addBook(Book book) {
    setState(() {
      books.add(book);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Align(
          alignment: Alignment.centerRight,
          child: Text("CET STORE 103"),
        ),
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final b = books[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.network(b.imageUrl, width: 50, fit: BoxFit.cover),
              title: Text(b.title),
              subtitle: Text("${b.author} • ${b.category}"),
              trailing: Text("${b.price} ฿"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(book: b),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => InsertPage(onAdd: _addBook),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
