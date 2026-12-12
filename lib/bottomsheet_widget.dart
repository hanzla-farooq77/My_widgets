import 'package:material_ui/material_ui.dart';

class ShowModal extends StatefulWidget {
  const ShowModal({super.key});

  @override
  State<ShowModal> createState() => _ShowModalState();
}

class _ShowModalState extends State<ShowModal> {
  String choice = 'Nothing Selected';

  void openSheet() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () {
                setState(() => choice = 'Camera');
                Navigator.pop(sheetContext);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text('Gallery'),
              onTap: () {
                setState(() => choice = 'Gallery');
                Navigator.pop(sheetContext);
              },
            ),
            ListTile(
              leading: const Icon(Icons.message),
              title: const Text('Whatsapp'),
              onTap: () {
                setState(() => choice = 'Whatsapp');
                Navigator.pop(sheetContext);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Show Modal Bottom Sheet')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(choice, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: openSheet,
              child: const Text('Open The Sheet'),
            ),
          ],
        ),
      ),
    );
  }
}