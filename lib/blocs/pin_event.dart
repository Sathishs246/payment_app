import 'package:equatable/equatable.dart';

abstract class PinEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddDigit extends PinEvent {
  final String digit;
  AddDigit(this.digit);

  @override
  List<Object?> get props => [digit];
}

class DeleteDigit extends PinEvent {}

class ResetPin extends PinEvent {}
