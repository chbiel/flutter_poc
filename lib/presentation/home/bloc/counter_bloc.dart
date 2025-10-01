//Dependencies:
import 'package:drift/drift.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:play_around/persistence/counters.dart';

//Paths
import '../../../persistence/database.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  final CountersDao databaseHelper;

  CounterBloc(this.databaseHelper) : super(CounterInitial()) {
    on<LoadCounters>(_onLoadCounters);
    on<AddCounter>(_onAddCounter);
    on<UpdateCounter>(_onUpdateCounter);
    on<DeleteCounter>(_onDeleteCounter);
    on<IncrementCounter>(_onIncrementCounter);
  }

  // This function is for fetching the items.
  void _onLoadCounters(LoadCounters event, Emitter<CounterState> emit) async {
    emit(CounterLoadInProgress());
    try {
      final items = await databaseHelper.getAllCounters();
      if (items.isEmpty) emit(CounterLoadSuccess([await databaseHelper.initializeCounter()]));
      emit(CounterLoadSuccess(items));
    } catch (_) {
      emit(const CounterOperationFailure("Failed to fetch the items in the database"));
    }
  }

  // This function is for adding items.
  void _onAddCounter(AddCounter event, Emitter<CounterState> emit) async {
    await databaseHelper.insertCounter(CountersCompanion(value: Value(0)));
    add(LoadCounters());
  }

  // This function is for updating items.
  void _onUpdateCounter(UpdateCounter event, Emitter<CounterState> emit) async {
    await databaseHelper.updateCounter(event.id, event.value);
    add(LoadCounters());
  }

  //This function is for deleting items with specific id.
  void _onDeleteCounter(DeleteCounter event, Emitter<CounterState> emit) async {
    await databaseHelper.deleteCounter(event.id);
    add(LoadCounters());
  }

  void _onIncrementCounter(IncrementCounter event, Emitter<CounterState> emit) async {
    await databaseHelper.incrementCounter(event.id);
    add(LoadCounters());
  }
}
