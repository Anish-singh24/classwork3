import 'package:material_ui/material_ui.dart';
import 'aoc_page.dart';
import 'arithmetic_page.dart';
import 'si_page.dart';
import 'sd_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to Classwork 3',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const AOCPage()));
              },
              child: const Text('Area of Circle'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const ArithmeticPage()));
              },
              child: const Text('Arithmetic'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const SIPage()));
              },
              child: const Text('Simple Interest'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const SDPage()));
              },
              child: const Text('Student Details'),
            ),
          ],
        ),
      ),
    );
  }
}