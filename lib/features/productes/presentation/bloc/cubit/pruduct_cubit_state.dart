part of 'pruduct_cubit_cubit.dart';

sealed class PruductState extends Equatable {
  const PruductState();

  @override
  List<Object> get props => [];
}

final class PruductInitial extends PruductState {}

final class SuccessGetProduct extends PruductState {
  final List<Productes> productes;

  const SuccessGetProduct({required this.productes});
  @override
  List<Object> get props => [productes];
}

final class FailedGetProduct extends PruductState {
  final String message;

  const  FailedGetProduct({required this.message});
   @override
  List<Object> get props => [message];
}

final class LoadingState extends PruductState {}
