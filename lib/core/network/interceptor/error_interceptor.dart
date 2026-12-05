import 'package:dio/dio.dart';
import 'package:kickoff/core/exception/dio_exception_mapper.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final appException = DioExceptionMapper.map(err);

    final newErr = DioException(requestOptions: err.requestOptions, response: err.response, type: err.type,
      error: appException, message: appException.message,
    );

    handler.next(newErr);
  }
}