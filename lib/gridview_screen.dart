import 'package:material_ui/material_ui.dart';

class GridviewScreen extends StatelessWidget {
 new({super.key});
  final products = ['Shoes', 'Watch', 'Bag', 'Phone', 'Cap'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("This Is GridView Screen")),
      ),
      body: Center(
        child: GridView.builder(
          padding: const EdgeInsets.all(15),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            return Card(
              child: Center(child: Text(products[index])),
            );
          },
      ),
    ));
  }
}