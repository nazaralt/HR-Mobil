import 'package:flutter/material.dart';
import '../theme/ui_components.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      title: title,
      child: const Center(
        child: Text(
          'Bu ekran yakında eklenecek.',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
