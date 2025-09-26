import 'package:dependencies/main.dart';
import 'package:flutter/material.dart';
import 'package:module_two/bloc/counter_two_bloc.dart';

@RoutePage(name: 'ModuleTwoRoute')
class ModuleTwoScreen extends StatelessWidget {
  const ModuleTwoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterTwoBloc(),
      child: const _ModuleTwoView(),
    );
  }
}

class _ModuleTwoView extends StatelessWidget {
  const _ModuleTwoView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Module Two')),
      body: Column(
        children: [
          const Center(child: Text('This is Module Two Screen')),
          BlocBuilder<CounterTwoBloc, CounterTwoState>(
            builder: (context, state) {
              return Text(
                'Counter Value: ${state.counterValue}',
                style: Theme.of(context).textTheme.headlineMedium,
              );
            },
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  context.read<CounterTwoBloc>().add(IncrementTwoEvent());
                },
              ),
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: () {
                  context.read<CounterTwoBloc>().add(DecrementTwoEvent());
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
