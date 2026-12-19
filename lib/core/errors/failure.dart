/// Typed application failures.
///
/// Repositories translate low-level exceptions (database, file system,
/// network) into these, so the presentation layer never depends on
/// implementation-specific error types. Failures carry a technical
/// [message] (English, for logs) and an optional [cause]; the UI maps the
/// failure type to a localized message.
sealed class Failure implements Exception {
  const Failure(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() =>
      '$runtimeType: $message${cause == null ? '' : ' ($cause)'}';
}

/// A local persistence operation failed.
final class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message, {super.cause});
}

/// Input did not satisfy a domain rule.
final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// The requested content does not exist locally.
final class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}
