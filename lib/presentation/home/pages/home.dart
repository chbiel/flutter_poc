import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:play_around/persistence/database.dart';
import 'package:play_around/presentation/home/bloc/counter_bloc.dart';

import '../../../persistence/counters.dart';
import '../../../service_locator.dart';
import '../widgets/counter.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(title),
      ),
      body: BlocProvider(
        create: (context) => CounterBloc(CountersDao(sl.get<AppDatabase>())),
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            switch (state) {
              case CounterInitial():
                context.read<CounterBloc>().add(LoadCounters());
                break;
              case CounterLoadInProgress():
                return const Center(child: CircularProgressIndicator());
              case CounterOperationFailure():
                return Center(child: Text('Failed to load counter: ${state.message}'));
              case CounterLoadSuccess():
                return Center(
                  // Center is a layout widget. It takes a single child and positions it
                  // in the middle of the parent.
                  child: Column(
                    // Column is also a layout widget. It takes a list of children and
                    // arranges them vertically. By default, it sizes itself to fit its
                    // children horizontally, and tries to be as tall as its parent.
                    //
                    // Column has various properties to control how it sizes itself and
                    // how it positions its children. Here we use mainAxisAlignment to
                    // center the children vertically; the main axis here is the vertical
                    // axis because Columns are vertical (the cross axis would be
                    // horizontal).
                    //
                    // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
                    // action in the IDE, or press "p" in the console), to see the
                    // wireframe for each widget.
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[CounterWidget(dao: CountersDao(sl.get<AppDatabase>()), counter: state.items[0])],
                  ),
                );
            }

            // if (state is CounterInitial) {
            //   context.read<CounterBloc>().add(LoadCounters());
            // } else if (state is CounterLoadInProgress) {
            //   return const Center(child: CircularProgressIndicator());
            // } else if (state is CounterOperationFailure) {
            //   return Center(child: Text('Failed to load counter: ${state.message}'));
            // } else if (state is CounterLoadSuccess) {
            //   return Center(
            //     // Center is a layout widget. It takes a single child and positions it
            //     // in the middle of the parent.
            //     child: Column(
            //       // Column is also a layout widget. It takes a list of children and
            //       // arranges them vertically. By default, it sizes itself to fit its
            //       // children horizontally, and tries to be as tall as its parent.
            //       //
            //       // Column has various properties to control how it sizes itself and
            //       // how it positions its children. Here we use mainAxisAlignment to
            //       // center the children vertically; the main axis here is the vertical
            //       // axis because Columns are vertical (the cross axis would be
            //       // horizontal).
            //       //
            //       // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
            //       // action in the IDE, or press "p" in the console), to see the
            //       // wireframe for each widget.
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       children: <Widget>[CounterWidget(dao: CountersDao(database), id: state.items[0].id)],
            //     ),
            //   );
            // }

            return Container();
          },
        ),
      ),

      // floatingActionButton: FloatingActionButton(
      //   onPressed: () => context.read<CounterCubit>().increment(),//_incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
