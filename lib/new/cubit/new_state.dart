part of 'new_cubit.dart';

@immutable
sealed class SimpleState {}

class SimpleInitial extends SimpleState {}

class SimpleLoading extends SimpleState {}

class SimpleLoaded extends SimpleState {}
