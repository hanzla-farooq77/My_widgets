import 'package:material_ui/material_ui.dart';

class AnimatedScreen extends StatefulWidget {
  const AnimatedScreen({super.key});

  @override
  State<AnimatedScreen> createState() => _AnimatedScreenState();
}

class _AnimatedScreenState extends State<AnimatedScreen> {
  bool isBig = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: const Text('AnimatedContainer'))),
      body: Center(
        child: GestureDetector(
          onTap: () => setState(() => isBig = !isBig),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            width: isBig ? 250 : 120,
            height: isBig ? 250 : 120,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isBig ? Colors.purple : Colors.blue,
              borderRadius: BorderRadius.circular(isBig ? 40 : 12),
            ),
            child: const Text(
              'Tap',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}