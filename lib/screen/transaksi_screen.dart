import 'package:flutter/material.dart';

class TransaksiScreen extends StatelessWidget {
  final Map<String, dynamic>? trx;

  const TransaksiScreen({super.key, this.trx});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Transaksi")),
      body: trx == null
          ? const Center(child: Text("Belum ada transaksi"))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ✅ Card Detail Transaksi
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Detail Transaksi",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Divider(height: 20, thickness: 1),

                          Row(
                            children: [
                              const Icon(Icons.person, color: Colors.blue),
                              const SizedBox(width: 10),
                              Text("Nama: ${trx!["nama"]}"),
                            ],
                          ),
                          const SizedBox(height: 10),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.home, color: Colors.orange),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                    "Alamat: Desa ${trx!["desa"]}, Kec. ${trx!["kecamatan"]}"),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  color: Colors.redAccent),
                              const SizedBox(width: 10),
                              Text("Jarak: ${trx!["jarak"].toStringAsFixed(2)} km"),
                            ],
                          ),
                          const SizedBox(height: 10),

                          Row(
                            children: [
                              const Icon(Icons.local_shipping,
                                  color: Colors.green),
                              const SizedBox(width: 10),
                              Text("Ongkir: Rp ${trx!["ongkir"]}"),
                            ],
                          ),
                          const SizedBox(height: 10),

                          Row(
                            children: [
                              const Icon(Icons.shopping_cart,
                                  color: Colors.purple),
                              const SizedBox(width: 10),
                              Text("Belanja: Rp ${trx!["totalBelanja"]}"),
                            ],
                          ),
                          const Divider(height: 20, thickness: 1),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text("Total Bayar",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16)),
                              Text(
                                "Rp ${trx!["totalBayar"]}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          Row(
                            children: [
                              const Icon(Icons.payment,
                                  color: Colors.deepPurple),
                              const SizedBox(width: 10),
                              Text("Metode: ${trx!["metodePembayaran"]}"),
                            ],
                          ),
                          const SizedBox(height: 10),

                          Row(
                            children: [
                              const Icon(Icons.access_time,
                                  color: Colors.grey),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text("Waktu: ${trx!["waktu"]}"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ✅ Tombol kembali
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    icon: const Icon(Icons.home),
                    label: const Text(
                      "Kembali ke Beranda",
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                ],
              ),
            ),
    );
  }
}
