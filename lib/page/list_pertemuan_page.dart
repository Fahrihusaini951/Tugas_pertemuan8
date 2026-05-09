import 'package:flutter/material.dart';
import 'forum_page.dart';

class ListPertemuanPage extends StatelessWidget {
  const ListPertemuanPage({super.key}); // ✅ Ditambahkan

  final List<Map<String, String>> data = const [
    // ✅ Ditambahkan const
    {"title": "Pertemuan 1", "subtitle": "Pengenalan Android"},
    {"title": "Pertemuan 2", "subtitle": "Widget & Button"},
    {"title": "Pertemuan 3", "subtitle": "Activity & Intent"},
    {"title": "Pertemuan 4", "subtitle": "Toast & AlertDialog"},
    {"title": "Pertemuan 5", "subtitle": "ListView"},
    {"title": "Pertemuan 6", "subtitle": "Checkbox"},
    {"title": "Pertemuan 7", "subtitle": "Radio Button"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 5"), // ✅ Ditambahkan const
        backgroundColor: const Color.fromARGB(
          255,
          62,
          154,
          117,
        ), // ✅ Ditambahkan const
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ), // ✅ Ditambahkan const
            child: ListTile(
              leading: const Icon(Icons.menu), // ✅ Ditambahkan const
              title: Text(data[index]["title"]!),
              subtitle: Text(data[index]["subtitle"]!),
              trailing: const Icon(
                Icons.arrow_forward_ios,
              ), // ✅ Ditambahkan const
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ForumPage(
                      title: data[index]["title"]!,
                      subtitle: data[index]["subtitle"]!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
