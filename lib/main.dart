import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: TugasCalcu1()));
}

class TugasCalcu1 extends StatefulWidget {
  @override
  State<TugasCalcu1> createState() => _TugasCalcu1State();
}

class _TugasCalcu1State extends State<TugasCalcu1> {
  String pilih = "Pilih Rumus";
  double? hasil;
  TextEditingController sisiController = TextEditingController();
  TextEditingController rController = TextEditingController();
  TextEditingController tController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tugas Calculator', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.black87,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Pilih Salah Satu Rumus :',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Center(
              child: DropdownButton<String>(
                value: pilih,
                items: [
                  DropdownMenuItem(
                    value: 'Pilih Rumus',
                    child: Text('Pilih Rumus'),
                  ),
                  DropdownMenuItem(value: 'Kubus', child: Text('Volume Kubus')),
                  DropdownMenuItem(
                    value: 'Tabung',
                    child: Text('Volume Tabung'),
                  ),
                  DropdownMenuItem(
                    value: 'Kerucut',
                    child: Text('Volume Kerucut'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    pilih = value!;
                    hasil = null;
                  });
                },
              ),
            ),
            SizedBox(height: 20),
            if (pilih == 'Kubus') ...[
              TextFormField(
                controller: sisiController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Masukkan sisi',
                  border: OutlineInputBorder(),
                ),
              ),
            ],

            if (pilih == 'Tabung') ...[
              TextFormField(
                controller: rController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Masukkan jari-jari',
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 10),

              TextFormField(
                controller: tController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Masukkan tinggi',
                  border: OutlineInputBorder(),
                ),
              ),
            ],

            if (pilih == 'Kerucut') ...[
              TextFormField(
                controller: rController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Masukkan jari-jari',
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 10),

              TextFormField(
                controller: tController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Masukkan tinggi',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
            if (pilih != 'Pilih Rumus') ...[
              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (pilih == "Kubus") {
                        double s = double.tryParse(sisiController.text) ?? 0;
                        hasil = s * s * s;
                      }

                      if (pilih == "Tabung") {
                        double r = double.tryParse(rController.text) ?? 0;
                        double t = double.tryParse(tController.text) ?? 0;

                        hasil = 3.14 * r * r * t;
                      }

                      if (pilih == "Kerucut") {
                        double r = double.tryParse(rController.text) ?? 0;
                        double t = double.tryParse(tController.text) ?? 0;

                        hasil = (1 / 3) * 3.14 * r * r * t;
                      }
                    });
                  },

                  child: Text("Hitung"),
                ),
              ),
            ],
            SizedBox(height: 20),
            if (hasil != null) ...[
              Text(
                'Hasil: $hasil',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
