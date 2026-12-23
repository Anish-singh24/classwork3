import 'package:material_ui/material_ui.dart';

class SDPage extends StatefulWidget {
  const SDPage({super.key});

  @override
  State<SDPage> createState() => _SDPageState();
}

class _SDPageState extends State<SDPage> {
  final name = TextEditingController();
  final age = TextEditingController();
  final address = TextEditingController();

  String details = '';

  void showDetails() {
    setState(() {
      details =
          'Name: ${name.text}\nAge: ${age.text}\nAddress: ${address.text}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Student Name'),
            ),
            TextField(
              controller: age,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Age'),
            ),
            TextField(
              controller: address,
              decoration: const InputDecoration(labelText: 'Address'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: showDetails,
              child: const Text('Submit'),
            ),
            const SizedBox(height: 20),
            Text(details),
          ],
        ),
      ),
    );
  }
}