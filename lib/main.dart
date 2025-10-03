import 'package:flutter/material.dart';
import 'package:manajemen_keuangan/db/database_instance.dart';
import 'package:manajemen_keuangan/models/transaksi_model.dart';
import 'package:manajemen_keuangan/screens/create_screen.dart';
import 'package:manajemen_keuangan/screens/update_screen.dart';
import 'package:manajemen_keuangan/splash_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Management Keuangan",
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  DatabaseInstance? databaseInstance;

  Future _refresh() async {
    setState(() {});
  }

  void initState() {
    databaseInstance = DatabaseInstance();
    initDatabase();
    super.initState();
  }

  Future initDatabase() async {
    await databaseInstance!.database();
    setState(() {});
  }

  showAlertDialog(BuildContext context, int idTransaksi) {
    Widget okButton = TextButton(
      child: Text("yakin"),
      onPressed: () async {
        await databaseInstance!.hapus(idTransaksi);
        Navigator.of(context, rootNavigator: true).pop();
        setState(() {});
      },
    );

    AlertDialog alertDialog = AlertDialog(
      title: Text('AlertDialog Title'),
      content: Text("Anda yakin ingin menghapus ? "),
      actions: [okButton],
    );

    showDialog(
      context: context,
      builder: (BuildContext content) {
        return alertDialog;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.green,
        title: const Text(
          "Management Keuangan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: IconButton(
              icon: Icon(Icons.add, color: Colors.white),

              onPressed: () {
                Navigator.of(context)
                    .push(
                      MaterialPageRoute(builder: (context) => CreateScreen()),
                    )
                    .then((value) {
                      setState(() {});
                    });
              },
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 20),
              FutureBuilder(
                future: databaseInstance!.totalPemasukan(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Text("-");
                  } else {
                    if (snapshot.hasData) {
                      return Text(
                        "Total Pemasukan : RP ${snapshot.data.toString()}",
                      );
                    } else {
                      return Text("");
                    }
                  }
                },
              ),
              SizedBox(height: 20),
              FutureBuilder(
                future: databaseInstance!.totalPengeluaran(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Text("-");
                  } else {
                    if (snapshot.hasData) {
                      return Text(
                        "Total Pengeluaran : RP ${snapshot.data.toString()}",
                      );
                    } else {
                      return Text("");
                    }
                  }
                },
              ),

              FutureBuilder<List<TransaksiModel>>(
                future: databaseInstance!.getAll(),
                builder: (context, snapshot) {
                  print('Hasil : ' + snapshot.data.toString());
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Text("data");
                  } else {
                    if (snapshot.hasData) {
                      return Expanded(
                        child: ListView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(snapshot.data![index].name!),
                              subtitle: Text(
                                snapshot.data![index].total.toString(),
                              ),
                              leading: snapshot.data![index].type == 1
                                  ? Icon(Icons.download, color: Colors.green)
                                  : Icon(Icons.upload, color: Colors.red),

                              trailing: Wrap(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      Navigator.of(context)
                                          .push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  UpdateScreen(
                                                    transaksiModel:
                                                        snapshot.data![index],
                                                  ),
                                            ),
                                          )
                                          .then((value) {
                                            setState(() {});
                                          });
                                    },
                                    icon: Icon(Icons.edit, color: Colors.grey),
                                  ),

                                  SizedBox(width: 20, height: 100),
                                  IconButton(
                                    onPressed: () {
                                      showAlertDialog(
                                        context,
                                        snapshot.data![index].id!,
                                      );
                                    },
                                    icon: Icon(Icons.delete, color: Colors.red),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      );
                    } else {
                      return Text("Tidak ada data");
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
