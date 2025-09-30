import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/counter_cubit.dart';

class Counter extends StatelessWidget {
  const Counter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(0),
      child: BlocBuilder<CounterCubit, int>(
        builder: (context, count) {
          return Column(
            children: [
              const Text('You have pushed the button this many times:'),
              Text('$count', style: Theme.of(context).textTheme.headlineMedium),
              ElevatedButton.icon(
                onPressed: () => context.read<CounterCubit>().increment(),
                label: const Text('Increment'),
                icon: const Icon(Icons.add),
                style: ButtonStyle(),
              ),
            ],
          );
        },
      ),
    );
  }
}
