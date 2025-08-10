import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Model class untuk menyimpan data siswa
// Biasanya berisi atribut seperti nama, umur, kelas, dll.
// Dalam contoh ini, hanya ada nama siswa
class Siswa {
  String nama;
  Siswa(this.nama);
}

// Aplikasi utama yang mengatur tampilan dan navigasi (Root widget)
// Biasanya berisi MaterialApp atau CupertinoApp
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Siswa',
      home: HomePage(),
    );
  }
}

// Menampilkan daftar siswa dan tombol untuk menambah siswa baru (Halaman Utama)
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Daftar siswa (dummy) yang akan ditampilkan
  // Biasanya data ini diambil dari database atau API
  List<Siswa> siswaList = [Siswa("Budi"), Siswa("Siti")];

  void _tambahSiswa(String namaBaru) {
    setState(() {
      siswaList.add(Siswa(namaBaru));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Siswa"),
      ),
      body: ListView.builder(
        itemCount: siswaList.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(siswaList[index].nama),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddStudentPage(),
            ),
          );

          // Jika ada data dari halaman AddStudentPage, tambahkan
          if (result != null && result is String) {
            _tambahSiswa(result);
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

// Menampilkan form untuk memasukkan nama siswa baru
// Setelah disimpan, data akan dikirim kembali ke halaman utama
// Biasanya menggunakan StatefulWidget untuk menangani form input
// Validasi input juga dilakukan di sini
class AddStudentPage extends StatefulWidget {
  @override
  _AddStudentPageState createState() => _AddStudentPageState();
}

class _AddStudentPageState extends State<AddStudentPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tambah Siswa"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: InputDecoration(labelText: "Nama Siswa"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nama tidak boleh kosong";
                  }
                  if (value.length < 3) {
                    return "Minimal 3 karakter";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pop(context, _namaController.text);
                  }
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
