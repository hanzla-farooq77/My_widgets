import 'package:material_ui/material_ui.dart';
import 'package:widgets/animated_container.dart';
import 'package:widgets/bottomsheet_widget.dart';
import 'package:widgets/dissmissitem.dart';
import 'package:widgets/searchAnchor_bar.dart';
import 'package:widgets/segment_button.dart';
import 'package:widgets/sliver_appbar.dart';
import 'package:widgets/silver_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home:  DismissScreen(),
    );
  }
}
