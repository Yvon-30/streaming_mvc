import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/emission_controller.dart';
import 'views/home_page.dart';

void main() {
  runApp(const StreamingApp());
}

class StreamingApp extends StatelessWidget {
  const StreamingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => EmissionController()..chargerEmissions(),
      child: MaterialApp(
        title: 'Streaming Radio',
        theme: ThemeData(primarySwatch: Colors.amber),
        home: const HomePage(),
      ),
    );
  }
}
