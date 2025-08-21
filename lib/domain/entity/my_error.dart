import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:platform_channel_practice/domain/entity/exception.dart';

part 'my_error.freezed.dart';

enum ErrorType { unauthorized, network, server, type, unknown }

@freezed
abstract class MyError with _$MyError {
  const factory MyError({required ErrorType type, required String message}) =
      _MyError;
}

MyError mapException(Object e) {
  if (e is NetworkException) {
    return MyError(type: ErrorType.network, message: e.message);
  } else if (e is UnauthorizedException) {
    return MyError(type: ErrorType.unauthorized, message: e.message);
  } else if (e is ServerException) {
    return MyError(type: ErrorType.server, message: e.message);
  } else if (e is CastException) {
    return MyError(type: ErrorType.type, message: e.message);
  } else {
    return MyError(
      type: ErrorType.unknown,
      message: '예기치 못한 오류: ${e.toString()}',
    );
  }
}
