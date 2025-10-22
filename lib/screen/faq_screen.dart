import 'package:flutter/material.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _faqList = [
    {
      "question": "Apa itu E-Peken Gresik?",
      "answer":
          "E-Peken Gresik adalah aplikasi marketplace berbasis digital yang memudahkan masyarakat berbelanja produk UMKM lokal secara online."
    },
    {
      "question": "Bagaimana cara mendaftar akun?",
      "answer":
          "Anda dapat membuat akun baru dengan memilih menu Login lalu klik 'Buat Akun'. Lengkapi data diri Anda, kemudian akun siap digunakan."
    },
    {
      "question": "Apakah produk di E-Peken Gresik asli dari UMKM lokal?",
      "answer":
          "Ya, semua produk yang dijual berasal dari pelaku UMKM di Kabupaten Gresik yang sudah terdaftar."
    },
    {
      "question": "Bagaimana cara melakukan pembayaran?",
      "answer": "Pembayaran cukup dilakukan melalui e-wallet"
    },
    {
      "question": "Bagaimana jika ada kendala saat berbelanja?",
      "answer":
          "Jika mengalami kendala, Anda bisa menghubungi kami melalui menu 'Kontak' di aplikasi ini untuk mendapatkan bantuan."
    },
  ];

  String _searchQuery = "";

  RichText highlightText(String text, String query) {
    if (query.isEmpty) {
      return RichText(
        text: TextSpan(
          text: text,
          style: const TextStyle(color: Colors.black, fontSize: 15),
        ),
      );
    }

    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final spans = <TextSpan>[];
    int start = 0;
    int index;

    while ((index = lowerText.indexOf(lowerQuery, start)) != -1) {
      if (index > start) {
        spans.add(TextSpan(
          text: text.substring(start, index),
          style: const TextStyle(color: Colors.black, fontSize: 15),
        ));
      }
      spans.add(TextSpan(
        text: text.substring(index, index + query.length),
        style: const TextStyle(
          color: Colors.red,
          fontWeight: FontWeight.bold,
          backgroundColor: Color(0xFFFFF59D),
          fontSize: 15,
        ),
      ));
      start = index + query.length;
    }

    if (start < text.length) {
      spans.add(TextSpan(
        text: text.substring(start),
        style: const TextStyle(color: Colors.black, fontSize: 15),
      ));
    }

    return RichText(text: TextSpan(children: spans));
  }

  @override
  Widget build(BuildContext context) {
    final filteredFaq = _faqList.where((item) {
      final query = _searchQuery.toLowerCase();
      return item["question"]!.toLowerCase().contains(query) ||
          item["answer"]!.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text("FAQ"),
        backgroundColor: Colors.blue.shade800,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Material(
              elevation: 3,
              borderRadius: BorderRadius.circular(16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "Cari pertanyaan...",
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            setState(() {
                              _searchController.clear();
                              _searchQuery = "";
                            });
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
              ),
            ),
          ),
          Expanded(
            child: filteredFaq.isEmpty
                ? const Center(
                    child: Text(
                      "Tidak ada hasil ditemukan",
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredFaq.length,
                    itemBuilder: (context, index) {
                      final item = filteredFaq[index];
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05), // ✅ fix
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                        child: ExpansionTile(
                          title: highlightText(item["question"]!, _searchQuery),
                          iconColor: Colors.blue.shade700,
                          collapsedIconColor: Colors.blue.shade700,
                          childrenPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          children: [
                            Container(
                              alignment: Alignment.centerLeft,
                              child: highlightText(item["answer"]!, _searchQuery),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
