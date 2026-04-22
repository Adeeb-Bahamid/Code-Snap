import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    ColorScheme color = Theme.of(context).colorScheme;
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search Snippets...',
        hintStyle: TextStyle(
          color: color.onPrimary.withOpacity(0.5),
        ),
        prefixIcon: Icon(
          Icons.search,
          color: color.onPrimary.withOpacity(0.5),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(50),
        ),
        filled: true,
        fillColor: color.surface,
      ),
    );
  }
}
