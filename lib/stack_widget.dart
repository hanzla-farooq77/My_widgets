import 'package:material_ui/material_ui.dart';

class StackWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('This is Stack Widget')),
      ),
      body: Center(
        child: Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              width: 300,
              height: 200,
              color: Colors.blue,
            ),
            const Positioned(
              top: 50,
              left: 90,
              child: Icon(Icons.favorite, color: Colors.black),
            ),
            const Positioned(
              top: 50,
              left: 10,
              child: Icon(Icons.person, color: Colors.red),
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: ColoredBox(
                color: Colors.black54,
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: Center(child: Text('Shoes', style: TextStyle(color: Colors.white))),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}