import 'package:material_ui/material_ui.dart';

class SearchanchorBar extends StatefulWidget {
   new({super.key});

  @override
  State<SearchanchorBar> createState() => _SearchanchorBarState();
}

class _SearchanchorBarState extends State<SearchanchorBar> {
  @override
  final products = ['Shoes', 'Shirt', 'Watch', 'Bag', 'Phone'];
  String selected = 'Nothing Selected';
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
          padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              Center(
                child: SearchAnchor.bar(
                    barHintText: 'Search The Product',
                    suggestionsBuilder:(context,controller){
                      final query = controller.text.toLowerCase();
                      final results = products.where(
                            (p) => p.toLowerCase().contains(query),
                      );
                      return results.map(
                            (item) => ListTile(
                          title: Text(item),
                          onTap: () {
                            setState(() => selected = item);
                            controller.closeView(item);
                          },
                        ),
                      );
                    }
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}