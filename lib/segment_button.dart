
import 'package:material_ui/material_ui.dart';

class SegmentScreen extends StatefulWidget {
  const SegmentScreen({super.key});

  @override
  State<SegmentScreen> createState() => _SegmentScreenState();
}

class _SegmentScreenState extends State<SegmentScreen> {
  String selected = 'week';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SegmentedButton')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'day', label: Text('Day')),
                ButtonSegment(value: 'week', label: Text('Week')),
                ButtonSegment(value: 'month', label: Text('Month')),
              ],
              selected: {selected},
              onSelectionChanged: (value) {
                setState(() {
                  selected = value.first;
                });
              },
            ),
            const SizedBox(height: 20),
            Text('Selected: $selected', style: const TextStyle(fontSize: 22)),
          ],
        ),
      ),
    );
  }
}