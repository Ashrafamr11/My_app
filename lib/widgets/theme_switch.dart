import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class ThemeSwitch extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProv = Provider.of<ThemeProvider>(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.light_mode, size: 18),
        Switch(
          value: themeProv.isDark,
          onChanged: (_) => themeProv.toggleTheme(),
        ),
        Icon(Icons.dark_mode, size: 18),
      ],
    );
  }
}
