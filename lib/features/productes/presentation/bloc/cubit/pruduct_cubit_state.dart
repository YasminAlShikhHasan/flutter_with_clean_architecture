part of 'pruduct_cubit_cubit.dart';

sealed class PruductCubitState extends Equatable {
  const PruductCubitState();

  @override
  List<Object> get props => [];
}

final class PruductCubitInitial extends PruductCubitState {}

final class SuccessGetProduct extends PruductCubitState {
  final List<Productes> productes;

  const SuccessGetProduct({required this.productes});
  @override
  List<Object> get props => [productes];
}

final class FailedGetProduct extends PruductCubitState {
  final String message;

  const  FailedGetProduct({required this.message});
   @override
  List<Object> get props => [message];
}

final class LoadingState extends PruductCubitState {}
