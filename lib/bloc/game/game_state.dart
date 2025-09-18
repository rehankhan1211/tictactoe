import 'package:equatable/equatable.dart';

class GameState extends Equatable {
  final List<String> board;
  final String currentPlayer;
  final String winner;
  final List<int> winningIndices;
  final int xScore;
  final int oScore;
  final int draws;

  const GameState({
    required this.board,
    required this.currentPlayer,
    required this.winner,
    required this.winningIndices,
    required this.xScore,
    required this.oScore,
    required this.draws,
  });

  factory GameState.initial() {
    return const GameState(
      board: ['', '', '', '', '', '', '', '', ''],
      currentPlayer: 'X',
      winner: '',
      winningIndices: [],
      xScore: 0,
      oScore: 0,
      draws: 0,
    );
  }

  GameState copyWith({
    List<String>? board,
    String? currentPlayer,
    String? winner,
    List<int>? winningIndices,
    int? xScore,
    int? oScore,
    int? draws,
  }) {
    return GameState(
      board: board ?? this.board,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      winner: winner ?? this.winner,
      winningIndices: winningIndices ?? this.winningIndices,
      xScore: xScore ?? this.xScore,
      oScore: oScore ?? this.oScore,
      draws: draws ?? this.draws,
    );
  }

  @override
  List<Object> get props => [
        board,
        currentPlayer,
        winner,
        winningIndices,
        xScore,
        oScore,
        draws,
      ];
}
