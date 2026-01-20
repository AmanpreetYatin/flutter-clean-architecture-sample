import 'package:demo_application/exports.dart';


abstract class BaseState extends Equatable {
  const BaseState();
  @override
  List<Object?> get props => [];
}

class InitialState extends BaseState {}

class LoadingState extends BaseState {}

class SuccessState<T> extends BaseState {
  final T data;
  const SuccessState(this.data);

  @override
  List<Object?> get props => [data];
}

class ErrorState extends BaseState {
  final String message;
  const ErrorState(this.message);

  @override
  List<Object?> get props => [message];
}

class FailureState extends BaseState {
  final String error;
  FailureState(this.error);
}

