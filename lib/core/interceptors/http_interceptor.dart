import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:dio/dio.dart';

class HttpInterceptor extends Interceptor {
  final RedirectionCubit redirectionCubit;

  HttpInterceptor({required this.redirectionCubit});
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.type == DioExceptionType.connectionError || unauthorizedCodes.contains(err.response?.statusCode)) {
      redirectionCubit.restartApp();
    }
    super.onError(err, handler);
  }

  static const List<int> unauthorizedCodes = [401, 403];
}
