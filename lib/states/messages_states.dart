abstract class MessagesStates {}

class IddleMessage extends MessagesStates {}

class SucessMessage extends MessagesStates {
  final String message;

  SucessMessage({required this.message});
}

class ErrorMessage extends MessagesStates {
  final String message;

  ErrorMessage({required this.message});
}
