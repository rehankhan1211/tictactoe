import 'package:flutter/material.dart';
import '../bloc/game/game_state.dart';

class BoardWidget extends StatelessWidget {
  final GameState game;
  final Function(int) onCellTapped;

  const BoardWidget({
    super.key,
    required this.game,
    required this.onCellTapped,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
      ),
      itemCount: 9,
      itemBuilder: (context, index) => _buildCell(context, index),
    );
  }

  Widget _buildCell(BuildContext context, int index) {
    final mark = game.board[index];
    final isWinningCell = game.winningIndices.contains(index);

    return GestureDetector(
      onTap: () => onCellTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutBack,
        decoration: BoxDecoration(
          color: isWinningCell
              ? Colors.indigo.shade100
              : Theme.of(context).colorScheme.surface,
          border: Border.all(color: Colors.grey.shade300, width: 1.5),
        ),
        child: Center(
          child: AnimatedScale(
            scale: isWinningCell ? 1.25 : 1.0,
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutBack,
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: mark == 'X' ? Colors.indigo : Colors.deepOrange,
                shadows: isWinningCell
                    ? [
                        Shadow(
                          blurRadius: 14,
                          color: (mark == 'X')
                              ? Colors.indigo.withOpacity(0.6)
                              : Colors.deepOrange.withOpacity(0.6),
                          offset: const Offset(0, 6),
                        )
                      ]
                    : null,
              ),
              child: Text(mark),
            ),
          ),
        ),
      ),
    );
  }
}
