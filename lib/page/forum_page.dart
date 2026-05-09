import 'package:flutter/material.dart';
import 'form_page.dart';

// ================== MODEL BOOK ==================
class Book {
  String name;
  int price;
  bool isSelected;

  Book({required this.name, required this.price, this.isSelected = false});
}

// ================== FORUM PAGE ==================
class ForumPage extends StatefulWidget {
  final String title;
  final String subtitle;

  const ForumPage({super.key, required this.title, required this.subtitle});

  @override
  State<ForumPage> createState() => _ForumPageState();
}

class _ForumPageState extends State<ForumPage> {
  // ================== DATA BUKU ==================
  List<Book> books = [
    Book(name: "Buku Flutter", price: 50000),
    Book(name: "Buku UI/UX", price: 60000),
    Book(name: "Buku Database", price: 55000),
    Book(name: "Buku Pemrograman", price: 70000),
  ];

  int get totalHarga {
    return books
        .where((b) => b.isSelected)
        .fold(0, (sum, item) => sum + item.price);
  }

  int get totalItem {
    return books.where((b) => b.isSelected).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: const Color.fromARGB(255, 14, 125, 204),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(widget.subtitle, style: const TextStyle(color: Colors.purple)),

            const SizedBox(height: 20),

            const Text(
              "Pilih Buku",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // LIST BUKU
            Expanded(
              child: ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];

                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text(
                          book.name[0],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(book.name),
                      subtitle: Text("Rp ${book.price}"),
                      trailing: Checkbox(
                        value: book.isSelected,
                        onChanged: (value) {
                          setState(() {
                            book.isSelected = value!;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            // TOTAL
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [const Text("Total Item"), Text("$totalItem")],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total Harga"),
                      Text("Rp $totalHarga"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // BUTTON NAVIGASI KE FORM
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const FormPage()),
                  );
                },
                child: const Text("Isi Form Data"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
