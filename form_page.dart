import 'package:flutter/material.dart';
import 'data_model.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final namaC = TextEditingController();
  final emailC = TextEditingController();
  final umurC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 249, 90, 90),
        title: const Text("Halaman Formulir"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: namaC,
              decoration: const InputDecoration(
                labelText: "Nama",
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: emailC,
              decoration: const InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: umurC,
              decoration: const InputDecoration(
                labelText: "Umur",
                prefixIcon: Icon(Icons.cake),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                if (namaC.text.isEmpty ||
                    emailC.text.isEmpty ||
                    umurC.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Isi Data nya terlebih dahulu!")),
                  );
                } else {
                  Navigator.pop(
                    context,
                    UserData(
                      nama: namaC.text,
                      email: emailC.text,
                      umur: umurC.text,
                    ),
                  );
                }
              },
              child: const Text("Simpan Data"),
            )
          ],
        ),
      ),
    );
  }
}