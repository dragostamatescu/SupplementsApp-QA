import 'package:flutter/material.dart';

void main() {
  runApp(const SupplementsApp());
}

class SupplementsApp extends StatelessWidget {
  const SupplementsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Supplements QA',
      home: DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<String> stock = ["Vitamin C"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Supplements')),
      body: ListView.builder(
        itemCount: stock.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(stock[index]),
            // Locator for Appium
            key: Key('stock_item_${stock[index]}'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        // Locator for Appium
        key: const Key('add_new_button'),
        onPressed: () async {
          final newSupplement = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddScreen()),
          );
          if (newSupplement != null) {
            setState(() => stock.add(newSupplement));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Add Supplement')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              // Locator for Appium
              key: const Key('supplement_name_input'),
              decoration: const InputDecoration(labelText: 'Supplement Name'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              // Locator for Appium
              key: const Key('save_button'),
              onPressed: () {
                Navigator.pop(context, controller.text);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
