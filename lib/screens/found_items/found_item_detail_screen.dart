import 'package:flutter/material.dart';

class FoundItemDetailScreen extends StatelessWidget {
  const FoundItemDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Found Item Detail")),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.inventory, size: 100),
            SizedBox(height: 20),
            Text("Key"),
            Text("Found near Cafeteria"),
          ],
        ),
      ),
    );
  }
}
