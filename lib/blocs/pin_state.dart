import 'package:equatable/equatable.dart';

class PinState extends Equatable {
  final String enteredPin;
  final bool isError;

  const PinState({this.enteredPin = "", this.isError = false});

  PinState copyWith({String? enteredPin, bool? isError}) {
    return PinState(
      enteredPin: enteredPin ?? this.enteredPin,
      isError: isError ?? this.isError,
    );
  }

  @override
  List<Object?> get props => [enteredPin, isError];
}
