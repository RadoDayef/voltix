import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/network/api_result.dart';

class SplashRepo {
  Future<ApiResult<void>> getData() async {
    try {
      await Future.delayed(4.sec);
      return ApiResult.success(null);
    } catch (exception) {
      return ApiResult.failure(exception.toString());
    }
  }
}
