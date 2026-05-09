import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  // ================= CONTROLLER =================
  final TextEditingController namaC = TextEditingController();
  final TextEditingController umurC = TextEditingController();

  String gender = "";
  String pekerjaan = "";
  String tipeKerja = "";

  // ================= RESET =================
  void resetForm() {
    setState(() {
      namaC.clear();
      umurC.clear();
      gender = "";
      pekerjaan = "";
      tipeKerja = "";
    });
  }

  // ================= SIMPAN =================
  void simpanData() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Pendaftaran Berhasil!"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            buildItem("Nama Lengkap", namaC.text),
            buildItem("Umur", "${umurC.text} tahun"),
            buildItem("Jenis Kelamin", gender),
            buildItem("Pekerjaan", pekerjaan),
            buildItem("Tipe Pekerjaan", tipeKerja),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  Widget buildItem(String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Text("$title: "),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form dengan RadioButton"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Data Diri", style: TextStyle(fontSize: 18)),

            const SizedBox(height: 10),

            // NAMA
            TextField(
              controller: namaC,
              decoration: InputDecoration(
                labelText: "Nama Lengkap",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // UMUR
            TextField(
              controller: umurC,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Umur",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================= JENIS KELAMIN =================
            const Text("Jenis Kelamin"),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(  // ✅ Ditambah <String>
                    title: const Text("Laki-laki"),
                    value: "Laki-laki",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() => gender = value!);
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(  // ✅ Ditambah <String>
                    title: const Text("Perempuan"),
                    value: "Perempuan",
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() => gender = value!);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ================= PEKERJAAN =================
            const Text("Pekerjaan"),
            Wrap(
              spacing: 10,
              children: [
                choiceChip("Admin"),
                choiceChip("Guru"),
                choiceChip("Programmer"),
                choiceChip("Designer"),
                choiceChip("Pengusaha"),
              ],
            ),

            const SizedBox(height: 20),

            // ================= TIPE KERJA =================
            const Text("Tipe Pekerjaan"),

            radioTile("Full Time"),
            radioTile("Part Time"),
            radioTile("Freelance"),
            radioTile("Kontrak"),

            const SizedBox(height: 20),

            // ================= BUTTON =================
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: simpanData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text("Simpan Data"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: resetForm,
                    child: const Text("Reset"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ================= WIDGET =================
  Widget choiceChip(String label) {
    return ChoiceChip(
      label: Text(label),
      selected: pekerjaan == label,
      onSelected: (_) {
        setState(() {
          pekerjaan = label;
        });
      },
    );
  }

  Widget radioTile(String value) {
    return RadioListTile<String>(  // ✅ Ditambah <String>
      title: Text(value),
      value: value,
      groupValue: tipeKerja,
      onChanged: (val) {
        setState(() {
          tipeKerja = val!;
        });
      },
    );
  }
}