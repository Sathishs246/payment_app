import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/pin_model.dart';
import 'pin_event.dart';
import 'pin_state.dart';

class PinBloc extends Bloc<PinEvent, PinState> {
  final PinModel _pinModel = PinModel();

  PinBloc() : super(const PinState()) {
    on<AddDigit>((event, emit) {
      if (state.enteredPin.length < 4) {
        final newPin = state.enteredPin + event.digit;
        if (newPin.length == 4) {
          if (newPin == _pinModel.correctPin) {
            emit(state.copyWith(enteredPin: newPin, isError: false));
          } else {
            emit(state.copyWith(enteredPin: "", isError: true));
          }
        } else {
          emit(state.copyWith(enteredPin: newPin, isError: false));
        }
      }
    });

    on<DeleteDigit>((event, emit) {
      if (state.enteredPin.isNotEmpty) {
        emit(state.copyWith(
          enteredPin: state.enteredPin.substring(0, state.enteredPin.length - 1),
          isError: false,
        ));
      }
    });

    on<ResetPin>((event, emit) {
      emit(const PinState());
    });
  }
}
