import 'package:flutter/material.dart';
import '../bloc/game/game_state.dart';

class ScoreDisplay extends StatelessWidget {
  final GameState game;
  final bool isActive;
  final String player;

  const ScoreDisplay({
    super.key,
    required this.game,
    required this.isActive,
    required this.player,
  });

  @override
  Widget build(BuildContext context) {
    final score = player == 'X' ? game.xScore : game.oScore;
    final isWinner = game.winner == player;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isActive
                ? Theme.of(context).colorScheme.primaryContainer
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Text(
                'Player $player',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: isActive
                          ? Theme.of(context).colorScheme.onPrimaryContainer
                          : null,
                      fontWeight: isActive ? FontWeight.bold : null,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                score.toString(),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: isWinner
                          ? Theme.of(context).colorScheme.primary
                          : null,
                      fontWeight: isWinner ? FontWeight.bold : null,
                    ),
              ),
            ],
          ),
        ),
        if (isWinner)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              'Winner!',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }
}
