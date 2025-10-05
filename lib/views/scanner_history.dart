import 'package:flutter/material.dart';

class ScannerHistory extends StatelessWidget {
  const ScannerHistory({super.key});

  // dummy history
  final List<Map<String, String>> items = const [
    {"title": "https://itunes.com", "subtitle": "Data", "time": "16 Dec 2022, 9:30 pm"},
    {"title": "https://example.com", "subtitle": "Data", "time": "15 Dec 2022, 3:10 pm"},
    {"title": "https://site.com", "subtitle": "Data", "time": "1 Jan 2023, 12:20 pm"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Colors.blue[100],
      appBar: AppBar(
        title: const Text("History"),
        backgroundColor: Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final it = items[index];
          return Card(
            color: const Color(0xFF222222),
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFC107).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.qr_code, color: Color(0xFFFFC107)),
              ),
              title: Text(it["title"]!, style: const TextStyle(color: Colors.white)),
              subtitle: Text(it["subtitle"]! + " • " + it["time"]!, style: const TextStyle(color: Colors.white70, fontSize: 12)),
              trailing: IconButton(
                icon: const Icon(Icons.share, color: Colors.white70),
                onPressed: () {},
              ),
              onTap: () {
                Navigator.pop(context, it["title"]);
              },
            ),
          );
        },
      ),
    );
  }
}
