import 'package:flutter/material.dart';
import '../models/food_list.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _checkoutController = TextEditingController();
  int _totalHarga = 0;

  @override
  void dispose() {
    _checkoutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final food = ModalRoute.of(context)!.settings.arguments as Food;

    return Scaffold(
      appBar: AppBar(title: const Text("Detail Page")),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(food.image, width: double.infinity, height: 300, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(food.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      Text(food.category, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Rp ${food.price}", style: const TextStyle(fontSize: 20, color: Colors.green, fontWeight: FontWeight.bold)),
                      Text("${food.calories} Kalori", style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                  const Divider(height: 30),
                  const Text("Deskripsi", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(food.description),
                  const SizedBox(height: 10),
                  const Text("Komposisi", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(food.ingredients.join(", ")),
                  const SizedBox(height: 30),
                  
                  // Bagian Checkout (Stateful)
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _checkoutController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Jumlah Pesan',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text("Harga Total"),
                          Text("Rp $_totalHarga", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          int jumlah = int.tryParse(_checkoutController.text) ?? 0;
                          _totalHarga = jumlah * food.price;
                        });
                      },
                      child: const Text('Checkout'),
                    ),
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