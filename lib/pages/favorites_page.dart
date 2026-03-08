import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/my_app_state.dart';
import '../widgets/favorite_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<MyAppState>();
    final favorites = appState.favorites;

    if (favorites.isEmpty) {
      return const Center(child: Text('Nothing here yet.'));
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: favorites
              .map(
                (el) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: FavoriteCard(text: el),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
