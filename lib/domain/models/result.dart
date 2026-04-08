import 'package:harvest/domain/models/app_error.dart';

sealed class Result<T> {}

class Success<T> extends Result<T> {
  final T data;
  Success(this.data);
}

class Failure<T> extends Result<T> {
  final AppError error;
  final String? debugMessage;
  Failure(this.error, {this.debugMessage});
}

