import 'package:material_ui/material_ui.dart';

class DismissScreen extends StatefulWidget {
  const DismissScreen({super.key});

  @override
  State<DismissScreen> createState() => _DismissScreenState();
}

class _DismissScreenState extends State<DismissScreen> {
  final tasks = ['Study', 'Gym', 'Flutter practice', 'Namaz'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: const Text('Dismissible'))),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];

          return Dismissible(
            key: ValueKey(task),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (direction) {
              setState(() => tasks.removeAt(index));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$task Deleted')),
              );
            },
            child: ListTile(title: Text(task)),
          );
        },
      ),
    );
  }
}