abstract class GetStartState {}

class GetStartInitialState extends GetStartState {}
class GetStartLoadingState extends GetStartState {}
class GetStartLocationChangedState extends GetStartState {}

class GetStartSuccessState extends GetStartState {
  final String message;
  GetStartSuccessState(this.message);
}

class GetStartErrorState extends GetStartState {
  final String error;
  GetStartErrorState(this.error);
}