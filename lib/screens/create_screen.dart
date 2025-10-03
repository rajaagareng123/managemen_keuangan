import 'package:flutter/material.dart';
import 'package:manajemen_keuangan/db/database_instance.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  DatabaseInstance databaseInstance = DatabaseInstance();
  TextEditingController nameController = TextEditingController();
  TextEditingController totalController = TextEditingController();
  int _value = 1;

  void initState() {
    databaseInstance.database();
    super.initState();
  }

  // nilai sementara
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "Create",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(
            16.0,
          ), // untuk membuat tampilan elemen menjadi lebih rapi, teratur, dan lebih mudah dibaca atau dilihat.
          child: Column(
            //Pada Column, cross axis adalah horizontal (dari kiri ke kanan).
            crossAxisAlignment: CrossAxisAlignment
                .start, //  dalam Flutter yang digunakan untuk mengatur posisi variabel dalam widget Flex (seperti Row, Column, atau Flex) sepanjang sumbu lintang (cross axis).
            children: [
              Text("Nama"),
              TextField(controller: nameController),
              SizedBox(height: 30),
              Text("Tipe transaksi"),
              ListTile(
                title: Text("Pemasukan"),
                leading: Radio(
                  groupValue: _value,
                  value: 1,
                  onChanged: (value) {
                    setState(() {
                      _value = int.parse(value.toString());
                    });
                  },
                ),
              ),
              ListTile(
                title: Text("Pengeluaran"),
                leading: Radio(
                  groupValue: _value,
                  value: 2,
                  onChanged: (value) {
                    setState(() {
                      _value = int.parse(value.toString());
                    });
                  },
                ),
              ),
              SizedBox(height: 20),
              Text("Total"),
              TextField(controller: totalController),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  int idInsrt = await databaseInstance.insert({
                    'name': nameController.text,
                    'type': _value,
                    'total': totalController.text,
                    'created_at': DateTime.now().toString(),
                    'update_at': DateTime.now().toString(),
                  });
                  print("Sudah masuk : " + idInsrt.toString());
                  Navigator.pop(context);
                },

                child: Text("Simpan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
