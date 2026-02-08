import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/new/cubit/new_cubit.dart';

class SimplePage extends StatelessWidget {
  const SimplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SimpleCubit(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Cubit Example')),
        body: Center(
          child: BlocBuilder<SimpleCubit, SimpleState>(
            builder: (context, state) {
              if (state is SimpleLoading) {
                return const CircularProgressIndicator();
              }

              if (state is SimpleLoaded) {
                return const Text('Loaded');
              }

              return ElevatedButton(
                onPressed: () {
                  context.read<SimpleCubit>().load();
                },
                child: const Text('Load'),
              );
            },
          ),
        ),
      ),
    );
  }
}
