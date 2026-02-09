// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_clean/core/error/failure.dart';
import 'package:flutter_clean/core/string/failure_string.dart';
import 'package:flutter_clean/features/productes/domain/entites/productes.dart';
import 'package:flutter_clean/features/productes/domain/usecaces/get_all_product.dart';
import 'package:injectable/injectable.dart';


part 'pruduct_cubit_state.dart';
@injectable
class PruductCubit extends Cubit<PruductState> {
  final GetAllProductUseCase getAllProduct;
  PruductCubit(this.getAllProduct) : super(PruductInitial());
  Future<void> gitPOst() async {
    emit(LoadingState());
    final failureOrProduct = await getAllProduct();
    failureOrProduct.fold(
      (failure) {
        emit(FailedGetProduct(message: _mapFailureToMessage(failure)));
      },
      (result) {
        emit(SuccessGetProduct(productes: result));
      },
    );
  }
}

String _mapFailureToMessage(Failure failure) {
  switch (failure.runtimeType) {
    case ServerFailure():
      return SERVER_FAILURE_MESSAGE;
    case EmptyCachFailure():
      return EMPTY_CACH_FAILURE_MESSAGE;
    case OfflineFailure():
      return OFFLINE_FAILURE_MESSAGE;
    default:
      return "un Excepted error please try again....";
  }
}
