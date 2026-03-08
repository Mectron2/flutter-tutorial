import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/my_app_state.dart';

class FavoriteCard extends StatelessWidget {
  const FavoriteCard({super.key, required this.text});

  final WordPair text;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<MyAppState>();

    return Row(
      spacing: 10,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text.asLowerCase),
        ElevatedButton.icon(
          onPressed: () {
            appState.remove(text);
          },
          icon: const Icon(Icons.remove_circle),
          label: const Text('Like'),
        ),
      ],
    );
  }
}
