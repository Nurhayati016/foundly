import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../../services/database_service.dart';
import '../../models/lost_item_model.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String query = '';

  List<dynamic> get latestItems {
    List<dynamic> items = [];

    items.addAll(DatabaseService.getLostItems());
    items.addAll(DatabaseService.getFoundItems());

    items.sort((a, b) {
      String dateA = a is LostItemModel ? a.dateLost : a.dateFound;
      String dateB = b is LostItemModel ? b.dateLost : b.dateFound;
      return dateB.compareTo(dateA);
    });

    return items.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Foundly",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff2563EB),
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// BANNER
              Container(
                height: 130,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xff4F8DFD), Color(0xff6BA7FF)],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hai, Selamat Datang!",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              "Temukan barangmu atau bantu orang lain menemukan barangnya.",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),

                      const Icon(Icons.search, size: 70, color: Colors.white),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// SEARCH
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: "Cari barang hilang atau ditemukan...",
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    setState(() {
                      query = value;
                    });
                  },
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                "Fitur",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),

              const SizedBox(height: 15),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.5,
                children: [
                  featureCard(
                    Icons.location_off,
                    Colors.red,
                    "Lost",
                    "Laporan barang yang hilang",
                  ),
                  featureCard(
                    Icons.check_circle,
                    Colors.green,
                    "Found",
                    "Laporan barang yang ditemukan",
                  ),
                  featureCard(
                    Icons.shield,
                    Colors.orange,
                    "Tips Keamanan",
                    "Tips agar barang tidak hilang",
                  ),
                  featureCard(
                    Icons.info,
                    Colors.purple,
                    "About Foundly",
                    "Tentang aplikasi Foundly",
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Terbaru",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Lihat semua"),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              ...latestItems.map((item) {
                bool isLost = item is LostItemModel;

                return latestCard(
                  item.itemName,
                  item.location,
                  isLost ? "Lost" : "Found",
                  isLost ? Colors.red : Colors.green,
                  item.imageBytes,
                  item.imageUrl,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget featureCard(
    IconData icon,
    Color color,
    String title,
    String subtitle,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 221, 221, 223),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withOpacity(0.15),
            child: Icon(icon, color: color, size: 18),
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: Color.fromARGB(255, 124, 117, 117),
            ),
          ),
        ],
      ),
    );
  }

  Widget latestCard(
    String title,
    String location,
    String status,
    Color color,
    Uint8List? imageBytes,
    String imageUrl,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 253, 254),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.shade200,
            ),
            child: imageBytes != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.memory(imageBytes, fit: BoxFit.cover),
                  )
                : const Icon(Icons.image, color: Colors.grey),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  location,
                  style: const TextStyle(
                    color: Color.fromARGB(255, 19, 17, 17),
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
