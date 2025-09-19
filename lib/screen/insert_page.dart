import 'package:flutter/material.dart';
import '../models/book.dart';

class InsertPage extends StatefulWidget {
  final Function(Book) onAdd;
  const InsertPage({super.key, required this.onAdd});

  @override
  State<InsertPage> createState() => _InsertPageState();
}

class _InsertPageState extends State<InsertPage> {
  final _formKey = GlobalKey<FormState>();
  String? _title, _author, _category, _imageUrl;
  double? _price;

  final List<String> categories = [
    "วิชาการ",
    "โปรแกรมมิ่ง",
    "การ์ตูน",
    "นวนิยาย",
    "ทั่วไป"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("เพิ่มหนังสือใหม่")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: "ชื่อหนังสือ"),
                onSaved: (v) => _title = v,
                validator: (v) => v!.isEmpty ? "กรอกชื่อหนังสือ" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "ผู้แต่ง"),
                onSaved: (v) => _author = v,
                validator: (v) => v!.isEmpty ? "กรอกชื่อผู้แต่ง" : null,
              ),
              DropdownButtonFormField(
                decoration: const InputDecoration(labelText: "ประเภท"),
                items: categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => _category = v,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "ราคา (บาท)"),
                keyboardType: TextInputType.number,
                onSaved: (v) => _price = double.tryParse(v ?? "0"),
                validator: (v) => v!.isEmpty ? "กรอกราคา" : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "URL รูปปกหนังสือ"),
                onSaved: (v) => _imageUrl = v,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    final newBook = Book(
                      title: _title!,
                      author: _author!,
                      category: _category ?? "ทั่วไป",
                      price: _price ?? 0,
                      imageUrl: _imageUrl ??
                          "https://upload.wikimedia.org/wikipedia/commons/thumb/1/14/No_Image_Available.jpg/600px-No_Image_Available.jpg",
                    );
                    widget.onAdd(newBook);
                    Navigator.pop(context);
                  }
                },
                child: const Text("บันทึก"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
