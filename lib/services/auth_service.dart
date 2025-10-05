import 'package:dio/dio.dart';
import 'package:snapmart/utils/constant/api_constant.dart';
import 'package:snapmart/utils/isolate_helper.dart';

class AuthService{
final Dio _dio = Dio(
  BaseOptions(
    baseUrl: ApiConstant.baseUrl,
  ),
);
/*signUp start here*/
Future<Map<String,dynamic>> signUp(Map<String,dynamic> userData) async {
  final res = await _dio.post(ApiConstant.registerEndpoint,data: userData);
  final parsed =await IsolateHelper.parseJson(res.toString());
  return parsed;
}
/*signUp end here*/
/*signUp start here*/
  Future<Map<String,dynamic>> login(Map<String,dynamic> credentials) async {
    final res = await _dio.post(ApiConstant.loginEndpoint,data: credentials);
    final parsed =await IsolateHelper.parseJson(res.toString());
    return parsed;
  }
/*signUp end here*/
}