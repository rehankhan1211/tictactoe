import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tictactoe/bloc/game/game_bloc.dart';
import 'package:tictactoe/bloc/game/game_event.dart';
import 'package:tictactoe/bloc/game/game_state.dart';
import 'package:tictactoe/widgets/board_widget.dart';
import 'package:tictactoe/widgets/score_display.dart';

class TicTacToePage extends StatefulWidget {
  const TicTacToePage({super.key});

  @override
  State<TicTacToePage> createState() => _TicTacToePageState();
}

class _TicTacToePageState extends State<TicTacToePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _celebrationController;
  late final GameBloc _gameBloc;

  @override
  void initState() {
    super.initState();
    _gameBloc = GameBloc();
    _celebrationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
  }

  @override
  void dispose() {
    _gameBloc.close();
    _celebrationController.dispose();
    super.dispose();
  }

  void _handleCellTap(int index) {
    _gameBloc.add(MakeMove(index));
  }

  void _restart({bool keepScore = true}) {
    _gameBloc.add(ResetGame(keepScore: keepScore));
  }

  Widget _buildStatusText(GameState state) {
    if (state.winner.isNotEmpty) {
      return Text(
        state.winner == 'Draw' ? 'Draw!' : '${state.winner} wins!',
        style: Theme
            .of(context)
            .textTheme
            .headlineSmall
            ?.copyWith(
          color: state.winner == 'Draw' ? Colors.orange : Theme
              .of(context)
              .colorScheme
              .primary,
          fontWeight: FontWeight.bold,
        ),
      );
    }
    return const SizedBox.shrink();
  }

  List<Widget> _buildGameOverUI(GameState state) {
    return [
      const SizedBox(height: 24),
      Text(
        state.winner == 'Draw' ? 'Game Over - Draw!' : 'Player ${state
            .winner} wins!',
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 16),
      ElevatedButton(
        onPressed: () => _restart(keepScore: true),
        child: const Text('Play Again'),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _gameBloc,
      child: BlocListener<GameBloc, GameState>(
        listener: (context, state) {
          if (state.winner.isNotEmpty) {
            _celebrationController.forward(from: 0.0);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const SizedBox.shrink(),
            centerTitle: true,
            actions: [
              IconButton(
                tooltip: 'Reset board (keep scores)',
                onPressed: () => _restart(keepScore: true),
                icon: const Icon(Icons.refresh),
              ),
              IconButton(
                tooltip: 'Reset everything (clear scores)',
                onPressed: () => _restart(keepScore: false),
                icon: const Icon(Icons.clear_rounded),
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  BlocBuilder<GameBloc, GameState>(
                    builder: (context, state) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ScoreDisplay(
                            game: state,
                            isActive: state.currentPlayer == 'X' &&
                                state.winner.isEmpty,
                            player: 'X',
                          ),
                          if (state.winner.isNotEmpty) _buildStatusText(
                              state) else
                            const SizedBox(width: 24),
                          ScoreDisplay(
                            game: state,
                            isActive: state.currentPlayer == 'O' &&
                                state.winner.isEmpty,
                            player: 'O',
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: Center(
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: BlocBuilder<GameBloc, GameState>(
                          builder: (context, state) {
                            return BoardWidget(
                              game: state,
                              onCellTapped: _handleCellTap,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  BlocBuilder<GameBloc, GameState>(
                    builder: (context, state) {
                      if (state.winner.isNotEmpty) {
                        return Column(children: _buildGameOverUI(state));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}