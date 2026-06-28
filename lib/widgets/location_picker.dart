import 'package:flutter/material.dart';

/// Simple location picker: opens a searchable dialog with common locations.
class LocationPicker extends StatefulWidget {
  final TextEditingController controller;
  const LocationPicker({super.key, required this.controller});

  @override
  State<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  // A compact list with countries and some Indonesian provinces (examples).
  // You can extend this list as needed.
  static const List<String> _locations = [
    'Indonesia - Aceh',
    'Indonesia - Sumatera Utara',
    'Indonesia - Jakarta',
    'Indonesia - Bandung',
    'Indonesia - Jawa Barat',
    'Indonesia - Bali',
    'United States',
    'United Kingdom',
    'Australia',
    'Canada',
    'Malaysia',
    'Singapore',
    'India',
    'China',
    'Japan',
    'Germany',
    'France',
    'Brazil',
    'Argentina',
    'South Africa',
    'Other',
  ];

  void _openPicker() async {
    final result = await showDialog<String>(
      context: context,
      builder: (context) {
        String filter = '';
        return StatefulBuilder(
          builder: (context, setState) {
            final filtered = _locations
                .where((e) => e.toLowerCase().contains(filter.toLowerCase()))
                .toList();
            return Dialog(
              child: SizedBox(
                height: 420,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          labelText: 'Cari lokasi',
                          hintText: 'Cari lokasi atau ketik manual',
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (v) => setState(() => filter = v),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final item = filtered[index];
                          return ListTile(
                            title: Text(item),
                            onTap: () => Navigator.of(context).pop(item),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Theme.of(context).primaryColor,
                              ),
                              onPressed: () async {
                                final navigator = Navigator.of(context);
                                final manual = await showDialog<String>(
                                  context: context,
                                  builder: (context) {
                                    final t = TextEditingController();
                                    return AlertDialog(
                                      title: const Text('Masukkan lokasi'),
                                      content: TextField(
                                        controller: t,
                                        decoration: const InputDecoration(
                                          labelText: 'Lokasi manual',
                                          hintText: 'Kota, Provinsi, Negara',
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text('Batal'),
                                        ),
                                        ElevatedButton(
                                          onPressed: () => Navigator.pop(
                                            context,
                                            t.text.trim(),
                                          ),
                                          child: const Text('Pilih'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                                if (!mounted) return;
                                if (manual != null && manual.isNotEmpty) {
                                  navigator.pop(manual);
                                }
                              },
                              child: const Text('Masukkan manual'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('Tutup'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (result != null && result.isNotEmpty) {
      setState(() {
        widget.controller.text = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _openPicker,
      child: AbsorbPointer(
        child: TextField(
          controller: widget.controller,
          decoration: const InputDecoration(
            labelText: 'Lokasi Terakhir',
            prefixIcon: Icon(Icons.location_on_outlined),
          ),
        ),
      ),
    );
  }
}
