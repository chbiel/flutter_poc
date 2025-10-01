part of 'counter_bloc.dart';

sealed class CounterEvent extends Equatable {
  const CounterEvent();

  @override
  List<Object> get props => [];
}

//For fetching the items from the database.
class LoadCounters extends CounterEvent {}

//For adding an item in the database.
class AddCounter extends CounterEvent {
  // final String name;

  // const AddCounter(this.name);
  const AddCounter();
}

//For updating an existing item in the database.
class UpdateCounter extends CounterEvent {
  final String id;
  final int value;

  const UpdateCounter(this.id, this.value);
}

//For deleting a particular item in the database.
class DeleteCounter extends CounterEvent {
  final String id;

  const DeleteCounter(this.id);
}

class IncrementCounter extends CounterEvent {
  final String id;

  const IncrementCounter(this.id);
}
