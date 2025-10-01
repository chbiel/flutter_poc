import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:play_around/persistence/counters.dart';
import 'package:play_around/presentation/home/bloc/counter_bloc.dart';

import '../../../persistence/database.dart';

class CounterWidget extends StatelessWidget {
  final CountersDao dao;
  final Counter counter;

  const CounterWidget({super.key, required this.dao, required this.counter});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('You have pushed the button this many times:'),
        Text('${counter.value}', style: Theme.of(context).textTheme.headlineMedium),
        ElevatedButton.icon(
          onPressed: () => context.read<CounterBloc>().add(IncrementCounter(counter.id)),
          label: const Text('Increment'),
          icon: const Icon(Icons.add),
          style: ButtonStyle(),
        ),
      ],
    );
  }
}
