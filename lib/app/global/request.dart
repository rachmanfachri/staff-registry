import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'config.dart';

Future<Map<String, dynamic>> getRequest({
  required String endpoint,
  String? token,
}) async {
  var dio = Dio();
  endpoint = baseUrl + endpoint;
  Map<String, dynamic> ret = {};

  try {
    final response = await dio.get(endpoint);
    ret = {"statusCode": response.statusCode, "message": response.data};
  } catch (e) {
    Get.printError(info: 'Get request error: $e');
  }

  return ret;
}

Future<Map<String, dynamic>> postRequest({
  required String endpoint,
  required bodyData,
}) async {
  var dio = Dio();
  Map<String, dynamic> ret = {};
  endpoint = baseUrl + endpoint;
  dynamic post;

  try {
    post = await dio.post(endpoint, data: bodyData);
  } catch (g) {
    Get.printError(info: 'post send request error: $g\n$post');
  }

  try {
    ret = {"statusCode": post.statusCode, "message": post.body};
  } catch (f) {
    Get.printError(info: 'post request retrieve data error: $f');
  }

  return ret;
}
