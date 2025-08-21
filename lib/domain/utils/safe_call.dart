import 'dart:async';
import 'dart:developer';

import 'package:platform_channel_practice/domain/entity/my_error.dart';
import 'package:platform_channel_practice/domain/entity/result.dart';
import 'package:platform_channel_practice/domain/utils/retry_when.dart';

/// Error Handling Method
/// 정상동작 시 returnType: Result.success
/// 에러 시 returnType: Result.failure
Future<Result<T>> safeFuture<T>({
  required Future<dynamic> Function() api,
  required T Function(dynamic data) converter,
}) async {
  log("safeFuture");
  try {
    final data = await (() => api()).retryWhen(
      predicate: (error, retryCount, delay) {
        return Future.value(retryCount < 3); // 3번까지만 재시도
      },
    );
    final T result = converter(data);
    return Result.success(result);
  } catch (error) {
    log("safeFuture error");
    return Result.failure(mapException(error));
  }
}

Stream<Result<T>> safeStream<T>({
  required Stream<dynamic> Function() api,
  required T Function(dynamic data) converter,
}) {
  log("safeStream");
  return api()
      .map((dynamic data) {
        // 데이터가 들어올 때, converter 함수를 사용하여 안전하게 변환
        log("safeStream $data");
        final T result = converter(data);
        return Result.success(result);
      })
      .handleError((dynamic error) {
        // 스트림 파이프라인에서 발생하는 에러를 잡아서 Failure로 변환
        // ex) 플랫폼 채널 오류
        log("safeStream error");
        return Result.failure(mapException(error));
      });
}
