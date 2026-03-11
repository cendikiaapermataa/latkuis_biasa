import 'package:flutter/material.dart';
import '../models/food_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final String namaUser =
        ModalRoute.of(context)?.settings.arguments as String? ?? "User";

    return Scaffold(
      appBar: AppBar(title: const Text('Food Shop')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Selamat datang, $namaUser!',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: dummyFoods.length,
              itemBuilder: (context, index) {
                final dataFood = dummyFoods[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: Image.network(dataFood.image, width: 60, fit: BoxFit.cover),
                    title: Text(dataFood.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${dataFood.category} | Rp ${dataFood.price}"),
                    trailing: const ElevatedButton(
                      onPressed: null, // Hanya hiasan sesuai mockup
                      child: Text("Pesan"),
                    ),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/FoodDetail',
                        arguments: dataFood,
                      );
                    },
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