import 'package:flutter/material.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cart;
  final void Function(int total)? onCheckout;
  final VoidCallback? onCartUpdated; // ✅ callback baru ke HomeScreen

  const CartScreen({
    super.key,
    required this.cart,
    this.onCheckout,
    this.onCartUpdated, // ✅
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late List<bool> selectedItems;

  @override
  void initState() {
    super.initState();
    selectedItems = List.filled(widget.cart.length, false);
  }

  @override
  void didUpdateWidget(covariant CartScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.cart.length != selectedItems.length) {
      selectedItems = List.filled(widget.cart.length, false);
    }
  }

  void _notifyParent() {
    // ✅ Panggil callback agar HomeScreen update badge
    if (widget.onCartUpdated != null) {
      widget.onCartUpdated!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final List<Map<String, dynamic>> cart =
        args != null && args["cart"] != null
            ? List<Map<String, dynamic>>.from(args["cart"])
            : widget.cart;

    if (selectedItems.length != cart.length) {
      selectedItems = List.filled(cart.length, false);
    }

    // Hitung total harga item yang dicentang
    int total = 0;
    for (int i = 0; i < cart.length; i++) {
      if (selectedItems[i]) {
        final price = int.tryParse(
                cart[i]["price"].toString().replaceAll(RegExp(r'[^0-9]'), "")) ??
            0;
        total += price;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang Belanja"),
        backgroundColor: Colors.green,
        actions: [
          if (cart.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_rounded, color: Colors.white),
              tooltip: "Hapus semua item",
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Hapus Semua Item"),
                    content: const Text(
                        "Apakah Anda yakin ingin menghapus semua item dari keranjang?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Batal"),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () {
                          setState(() {
                            cart.clear();
                            selectedItems.clear();
                          });
                          _notifyParent(); // ✅ beri tahu HomeScreen
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Semua item dihapus dari keranjang"),
                            ),
                          );
                        },
                        child: const Text("Hapus Semua"),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: cart.isEmpty
          ? const Center(
              child: Text(
                "Keranjang masih kosong",
                style: TextStyle(fontSize: 16),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final product = cart[index];
                      final imageUrl = product["image"] ?? "";
                      final price = product["price"].toString();

                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: imageUrl.isNotEmpty
                                ? Image.network(
                                    imageUrl,
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                  )
                                : Container(
                                    width: 60,
                                    height: 60,
                                    color: Colors.grey[300],
                                    child: const Icon(Icons.image_not_supported),
                                  ),
                          ),
                          title: Text(
                            product["name"] ?? "Produk",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            "Rp$price",
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          trailing: Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Checkbox(
                                value: selectedItems[index],
                                onChanged: (value) {
                                  setState(() {
                                    selectedItems[index] = value ?? false;
                                  });
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline,
                                    color: Colors.red),
                                tooltip: "Hapus item",
                                onPressed: () {
                                  setState(() {
                                    cart.removeAt(index);
                                    selectedItems.removeAt(index);
                                  });
                                  _notifyParent(); // ✅ update badge HomeScreen
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          "${product["name"]} dihapus dari keranjang"),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        "Total: Rp$total",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.right,
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.payment_rounded),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: total > 0
                            ? () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CheckoutScreen(
                                      total: total,
                                      onSelesai: (trx) {
                                        if (widget.onCheckout != null) {
                                          widget.onCheckout!(total);
                                        }
                                      },
                                    ),
                                  ),
                                );
                              }
                            : null,
                        label: Text(
                          "Lanjut ke Checkout (Rp $total)",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
