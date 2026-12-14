import 'package:material_ui/material_ui.dart';

class ShelfScreen extends StatelessWidget {
  const ShelfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Books')),
      body: const Center(child: Text('Your shelves will appear here')),
    );
  }
}
