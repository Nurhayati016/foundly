import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/found_item_model.dart';
import '../../services/database_service.dart';
import '../../widgets/location_picker.dart';

class AddFoundItemScreen extends StatefulWidget {
  const AddFoundItemScreen({super.key});

  @override
  State<AddFoundItemScreen> createState() => _AddFoundItemScreenState();
}

class _AddFoundItemScreenState extends State<AddFoundItemScreen> {
  final itemNameController = TextEditingController();
  final locationController = TextEditingController();
  final descriptionController = TextEditingController();
  final selectedDateController = TextEditingController();
  final List<String> categories = [
    'Elektronik',
    'Dompet',
    'Kunci',
    'Tas',
    'Lainnya',
  ];
  String category = 'Elektronik';
  Uint8List? imageBytes;
  DateTime? selectedDate;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 900,
    );
    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        imageBytes = bytes;
      });
    }
  }

  Future<void> pickDate() async {
    final DateTime? result = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (result != null) {
      setState(() {
        selectedDate = result;
        selectedDateController.text =
            '${result.day.toString().padLeft(2, '0')}/${result.month.toString().padLeft(2, '0')}/${result.year}';
      });
    }
  }

  Future<void> saveItem() async {
    print("SAVE LOST DIKLIK");

    final name = itemNameController.text.trim();
    final location = locationController.text.trim();
    final description = descriptionController.text.trim();
    final user = FirebaseAuth.instance.currentUser;
    final finderName = user?.displayName ?? 'Pengguna';
    final userEmail = user?.email ?? '';

    if (name.isEmpty ||
        location.isEmpty ||
        description.isEmpty ||
        selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lengkapi semua data sebelum menyimpan')),
      );
      return;
    }

    final newItem = FoundItemModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      itemName: name,
      category: category,
      description: description,
      location: location,
      dateFound: selectedDate!.toIso8601String(),
      imageUrl: '',
      finderName: finderName,
      userEmail: userEmail,
      imageBytes: imageBytes,
    );

    await DatabaseService.addFoundItem(newItem);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Laporan ditemukan berhasil disimpan')),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    itemNameController.dispose();
    locationController.dispose();
    descriptionController.dispose();
    selectedDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Laporkan Barang Ditemukan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: imageBytes != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.memory(imageBytes!, fit: BoxFit.cover),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.photo_library,
                            size: 44,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Ketuk untuk pilih foto barang',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: itemNameController,
              decoration: const InputDecoration(
                labelText: 'Nama Barang',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            // Use location picker to choose countries / regions
            LocationPicker(controller: locationController),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              initialValue: category,
              items: categories
                  .map(
                    (String value) => DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    ),
                  )
                  .toList(),
              decoration: InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Color(0xFF7C4DFF)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(
                    color: Color(0xFF7C4DFF),
                    width: 2,
                  ),
                ),
                filled: true,
                fillColor: const Color(0xFFF6F7FF),
              ),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    category = value;
                  });
                }
              },
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: pickDate,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7C4DFF),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 16,
                ),
              ),
              icon: const Icon(Icons.calendar_today, color: Colors.white),
              label: Text(
                selectedDate == null
                    ? 'Pilih Tanggal Ditemukan'
                    : 'Tanggal: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: selectedDateController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Tanggal Ditemukan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: saveItem,
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(
                    const Color(0xFF7C4DFF),
                  ),
                  foregroundColor: MaterialStateProperty.all(Colors.white),
                  shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  overlayColor: MaterialStateProperty.all(
                    Colors.white.withOpacity(0.08),
                  ),
                ),
                child: const Text(
                  'Simpan Laporan',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
