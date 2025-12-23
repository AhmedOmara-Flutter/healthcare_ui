// import 'package:dio/dio.dart';
//
// class DioHelper {
//   static Dio? dio;
//
//   static init() {
//     dio = Dio(
//       BaseOptions(
//         baseUrl: 'https://student.valuxapps.com/api/',
//         receiveDataWhenStatusError: true,
//         headers: {' Content-Type': 'application/json', 'lang': 'ar'},
//       ),
//     );
//   }
//
//   static Future<Response> postLogin({
//     required String url,
//     required Map<String, dynamic> data,
//     Map<String, dynamic>? query,
//   }) async {
//     return await dio!.post(url, data: data, queryParameters: query);
//   }
//
//   static Future<Response> getData({
//     required String url,
//     required Map<String, dynamic> data,
//     Map<String, dynamic>? query,
//   }) async {
//     return await dio!.get(url, data: data, queryParameters: query);
//   }
// }
