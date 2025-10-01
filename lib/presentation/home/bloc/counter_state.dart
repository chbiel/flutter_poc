part of 'counter_bloc.dart';

sealed class CounterState extends Equatable {
  const CounterState();

  @override
  List<Counter> get props => [];
}

final class CounterInitial extends CounterState {}

class CounterLoadInProgress extends CounterState {}

class CounterLoadSuccess extends CounterState {
  final List<Counter> items;

  const CounterLoadSuccess(this.items);
}

class CounterOperationFailure extends CounterState {
  final String message;

  const CounterOperationFailure(this.message);
}
