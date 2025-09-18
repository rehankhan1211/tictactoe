import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

@immutable
abstract class GameEvent extends Equatable {
  const GameEvent();

  @override
  List<Object> get props => [];
}

class MakeMove extends GameEvent {
  final int index;
  
  const MakeMove(this.index);
  
  @override
  List<Object> get props => [index];
}

class ResetGame extends GameEvent {
  final bool keepScore;
  
  const ResetGame({this.keepScore = true});
  
  @override
  List<Object> get props => [keepScore];
}
