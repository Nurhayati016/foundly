import 'package:flutter/material.dart';

class LostItemDetailScreen extends StatelessWidget {
  const LostItemDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lost Item Detail")),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.search, size: 100),
            SizedBox(height: 20),
            Text("Wallet"),
            Text("Lost near Library"),
          ],
        ),
      ),
    );
  }
}
