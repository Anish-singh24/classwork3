import 'package:material_ui/material_ui.dart';

class SIPage extends StatefulWidget {
  const SIPage({super.key});

  @override
  State<SIPage> createState() => _SIPageState();
}

class _SIPageState extends State<SIPage> {
  final principal = TextEditingController();
  final time = TextEditingController();
  final rate = TextEditingController();
  double result = 0;

  void calculate() {
    double p = double.parse(principal.text);
    double t = double.parse(time.text);
    double r = double.parse(rate.text);

    setState(() {
      result = (p * t * r) / 100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Interest')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: principal,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Principal'),
            ),
            TextField(
              controller: time,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Time'),
            ),
            TextField(
              controller: rate,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Rate'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculate,
              child: const Text('Calculate'),
            ),
            Text('Simple Interest: $result'),
          ],
        ),
      ),
    );
  }
}