import 'package:material_ui/material_ui.dart';

class SilverAppbar extends StatefulWidget {
  const new({super.key});

  @override
  State<SilverAppbar> createState() => _SilverAppbarState();
}

class _SilverAppbarState extends State<SilverAppbar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
            clipBehavior: Clip.antiAlias,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: const Text('My Shop'),
              background: Image.network(
                'https://images.pexels.com/photos/18240248/pexels-photo-18240248.jpeg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverList.builder(
            itemCount: 30,
            itemBuilder: (context, i) => ListTile(title: Text('Item $i')),
          ),
        ],
      ),
    );
  }
}