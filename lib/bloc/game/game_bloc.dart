import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'game_event.dart';
import 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc() : super(GameState.initial()) {
    on<MakeMove>(_onMakeMove);
    on<ResetGame>(_onResetGame);
  }

  void _onMakeMove(MakeMove event, Emitter<GameState> emit) {
    if (state.board[event.index] != '' || state.winner != '') return;

    // Make the move
    final newBoard = List<String>.from(state.board);
    newBoard[event.index] = state.currentPlayer;

    // Check for winner
    String? winner;
    List<int> winningIndices = [];
    int newXScore = state.xScore;
    int newOScore = state.oScore;
    int newDraws = state.draws;

    final winningCombos = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // rows
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // columns
      [0, 4, 8], [2, 4, 6], // diagonals
    ];

    for (final combo in winningCombos) {
      final a = combo[0], b = combo[1], c = combo[2];
      if (newBoard[a] != '' &&
          newBoard[a] == newBoard[b] &&
          newBoard[a] == newBoard[c]) {
        winner = newBoard[a];
        winningIndices = [a, b, c];
        if (winner == 'X') newXScore++;
        if (winner == 'O') newOScore++;
        break;
      }
    }

    // Check for draw
    if (winner == null && !newBoard.contains('')) {
      winner = 'Draw';
      newDraws++;
    }

    emit(state.copyWith(
      board: newBoard,
      currentPlayer: winner == null ? (state.currentPlayer == 'X' ? 'O' : 'X') : state.currentPlayer,
      winner: winner ?? state.winner,
      winningIndices: winningIndices,
      xScore: newXScore,
      oScore: newOScore,
      draws: newDraws,
    ));
  }

  void _onResetGame(ResetGame event, Emitter<GameState> emit) {
    emit(GameState(
      board: List.filled(9, ''),
      currentPlayer: 'X',
      winner: '',
      winningIndices: [],
      xScore: event.keepScore ? state.xScore : 0,
      oScore: event.keepScore ? state.oScore : 0,
      draws: event.keepScore ? state.draws : 0,
    ));
  }
}
