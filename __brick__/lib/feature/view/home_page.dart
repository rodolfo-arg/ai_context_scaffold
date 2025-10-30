import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:{{project_name.snakeCase()}}/feature/cubit/app_cubit.dart';
import 'package:{{project_name.snakeCase()}}/feature/widgets/counter_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AppCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Center(
        child: BlocBuilder<AppCubit, AppState>(
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Counter',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  '${state.counter}',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 24),
                CounterButton(
                  label: 'Increment',
                  onPressed: cubit.incrementCounter,
                ),
                const SizedBox(height: 12),
                CounterButton(
                  label: 'Reset',
                  onPressed: cubit.resetCounter,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
