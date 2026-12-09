/// A friendly, user-safe failure. Raw transport errors never reach the UI.
sealed class Failure implements Exception {
  const Failure(this.message);
  final String message;

  @override
  String toString() => message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Network request failed']);
}

final class SaveFailure extends Failure {
  const SaveFailure([super.message = 'Save failed']);
}
