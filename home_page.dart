import 'package:flutter/material.dart';
import 'form_page.dart';
import 'data_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<UserData> dataList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hallo, Selamat datang!"),
        backgroundColor: const Color.fromARGB(255, 255, 90, 90),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 255, 90, 90),
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormPage()),
          );

          if (result != null && result is UserData) {
            setState(() {
              dataList.add(result);
            });
          }
        },
      ),

      body: dataList.isEmpty
          ? Center(
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18)),
                child: Container(
                  width: 250,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.favorite, color: Color.fromARGB(255, 255, 90, 90), size: 40),
                      SizedBox(height: 10),
                      Text(
                        "Selamat Datang!",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      Text("Tekan tombol tambah untuk mengisi data kamu"),
                    ],
                  ),
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: dataList.length,
              itemBuilder: (context, index) {
                final item = dataList[index];
                return Card(
                  elevation: 5,
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(item.nama[0].toUpperCase()),
                    ),
                    title: Text(item.nama),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.email),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            const Icon(Icons.cake, size: 16),
                            Text(" Umur: ${item.umur}"),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}