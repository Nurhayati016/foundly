import 'package:flutter/material.dart';

// Use simple internal `Item` type since this project uses separate models
// for found/lost items (`FoundItemModel` / `LostItemModel`).
class Item {
  final String name;
  final String location;
  final bool isLost;
  final String? assetImage; // local asset path (optional)

  const Item({
    required this.name,
    required this.location,
    required this.isLost,
    this.assetImage,
  });
}

class ItemCard extends StatelessWidget {
  final Item item;
  final VoidCallback? onTap;

  const ItemCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 3,
      child: ListTile(
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: item.assetImage != null
              ? Image.asset(
                  item.assetImage!,
                  width: 52,
                  height: 52,
                  fit: BoxFit.cover,
                )
              : CircleAvatar(
                  backgroundColor: item.isLost
                      ? Colors.red.shade100
                      : Colors.green.shade100,
                  child: Icon(
                    item.isLost ? Icons.search : Icons.inventory_2,
                    color: item.isLost ? Colors.red : Colors.green,
                  ),
                ),
        ),
        title: Text(item.name),
        subtitle: Text(item.location),
        trailing: Chip(
          backgroundColor: item.isLost
              ? Colors.red.shade50
              : Colors.green.shade50,
          label: Text(item.isLost ? "Lost" : "Found"),
        ),
      ),
    );
  }
}
