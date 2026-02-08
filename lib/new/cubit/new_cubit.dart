import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'new_state.dart';

class SimpleCubit extends Cubit<SimpleState> {
  SimpleCubit() : super(SimpleInitial());

  Future<void> load() async {
    emit(SimpleLoading());

    await Future.delayed(Duration(seconds: 3));

    emit(SimpleLoaded());
  }
}
