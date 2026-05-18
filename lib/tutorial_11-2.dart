import 'package:flutter/material.dart';

class Tutorial11_2 extends StatefulWidget {
  const Tutorial11_2({super.key});

  @override
  State<Tutorial11_2> createState() => _Tutorial11_2State();
}

class _Tutorial11_2State extends State<Tutorial11_2> {
  final List<Map<String, String>> _dataList = [
    {"title": "Makan Pagi", "subtitle": "Nasi Goreng"},
    {"title": "Minum Siang", "subtitle": "Es Jeruk"},
  ];

  void _showAddDialog() {
    TextEditingController titleController = TextEditingController();
    TextEditingController subtitleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Tambah Item"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(hintText: "Judul")),
            TextField(controller: subtitleController, decoration: const InputDecoration(hintText: "Deskripsi")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
          TextButton(
            onPressed: () {
              setState(() {
                _dataList.add({"title": titleController.text, "subtitle": subtitleController.text});
              });
              Navigator.pop(context);
            },
            child: const Text("Tambah"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tutorial 11-2")),
      body: ListView.builder(
        itemCount: _dataList.length,
        itemBuilder: (context, index) => ListTile(
          leading: const CircleAvatar(child: Icon(Icons.list)),
          title: Text(_dataList[index]["title"]!),
          subtitle: Text(_dataList[index]["subtitle"]!),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}