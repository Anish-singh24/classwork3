import 'package:material_ui/material_ui.dart';

class AOCPage extends StatefulWidget {
  const AOCPage({super.key});

  @override
  State<AOCPage> createState() => _AOCPageState();
}

class _AOCPageState extends State<AOCPage> {
  final radius = TextEditingController();
  double result = 0;

  void calculate() {
    double r = double.parse(radius.text);
    setState(() {
      result = 3.14 * r * r;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Area of Circle')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: radius,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Radius',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculate,
              child: const Text('Calculate'),
            ),
            Text('Area: $result'),
          ],
        ),
      ),
    );
  }
}