import 'package:flutter/material.dart';
import 'package:manajemen_keuangan/db/database_instance.dart';
import 'package:manajemen_keuangan/models/transaksi_model.dart';

class UpdateScreen extends StatefulWidget {
  final TransaksiModel transaksiModel;
  const UpdateScreen({Key? key, required this.transaksiModel})
    : super(key: key);

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  DatabaseInstance databaseInstance = DatabaseInstance();
  TextEditingController nameController = TextEditingController();
  TextEditingController totalController = TextEditingController();
  int _value = 1;

  void initState() {
    databaseInstance.database();
    nameController.text = widget.transaksiModel.name!;
    totalController.text = widget.transaksiModel.total!.toString();
    _value = widget.transaksiModel.type!;

    super.initState();
  }

  // nilai sementara
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          "Update",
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
                  onChanged: (value) {},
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
                  await databaseInstance.update(widget.transaksiModel.id!, {
                    'name': nameController.text,
                    'type': _value,
                    'total': totalController.text,
                    //'create_At': DateTime.now().toString(),
                    'update_At': DateTime.now().toString(),
                  });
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
