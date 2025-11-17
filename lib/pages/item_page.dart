import 'package:flutter/material.dart';
import '/data/data_box.dart';
import '/data/list_extension.dart';

class ItemPage extends StatefulWidget {
  const ItemPage({super.key});

  @override
  State<ItemPage> createState() => _ItemPageState();
}

class _ItemPageState extends State<ItemPage> {
  // Generic: Databox untuk menyimpan data string
  final Databox<String> _box = Databox<String>();
  final Databox<int> _lengthBox = Databox<int>();

  final TextEditingController _addController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';

  void _addItem() {
    final Text = _addController.text.trim();
    if (Text.isEmpty) return;

    setState(() {
      _box.add(Text);
      _lengthBox.add(Text.length);
      _addController.clear();
    });
  }

  void _clearAll() {
    setState(() {
      _box.clear();
      _searchQuery = '';
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Extension : Kita pakai FilterByQuery di list(string)
    final filteredItems = _box.items.filterByQuery(_searchQuery);
    final totalItems = _box.items.length;
    final totalChars = _lengthBox.items.fold<int>(
      0,
      (sum, value) => sum + value,
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text("Generic dan Extension DEMO"),
        actions: [
          if (_box.items.isNotEmpty)
            IconButton(
              onPressed: _clearAll,
              icon: const Icon(Icons.delete_forever),
              tooltip: "Hapus Semua",
            ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // texfield input tambah item
            TextField(
              controller: _addController,
              decoration: InputDecoration(
                labelText: "Tambahkan Item",
                hintText: 'Contoh : Apel, Anggur, Jeruk dll',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: _addItem,
                  icon: const Icon(Icons.add),
                ),
              ),
              onSubmitted: (_) => _addItem(),
            ),
            const SizedBox(height: 12),

            // textfield searching
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: "Cari Item",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 12),

            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Databox <string>
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Databox < String >',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('Jumlah Item : $totalItems'),
                      ],
                    ),

                    // DataBox < Int >
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          " Databox < Int >",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('Total panjang karakter : $totalChars'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: filteredItems.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada data atau hasil pencarian tidak ditemukan',
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredItems.length,
                      itemBuilder: (context, index) {
                        final item = filteredItems[index];
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(child: Text('${index + 1}')),
                            title: Text(item),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
