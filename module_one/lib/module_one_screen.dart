import 'package:dependencies/main.dart';
import 'package:flutter/material.dart';
import 'package:module_one/bloc/counter_bloc.dart';
import 'package:module_one/module_one.dart';

@RoutePage(
  name: 'ModuleOneRoute',
)
class ModuleOneScreen extends StatelessWidget {
  const ModuleOneScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CounterBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('Module One'),
        ),
        body: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            return Column(
              children: [
                Center(
                  child: Text(
                    'Counter Value: ${state.counterValue}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        getIt<CounterBloc>().add(IncrementEvent());
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        context.read<CounterBloc>().add(DecrementEvent());
                      },
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {
                    AutoRouter.of(context).pushPath('/module-two');
                  },
                  child: Text('Ir al segundo modulo'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
