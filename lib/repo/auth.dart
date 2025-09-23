import 'package:dio/dio.dart';
import 'package:nn_hire_main/network/api_client.dart';
import 'package:nn_hire_main/network/api_endpoints.dart' show ApiEndpoints;
import 'package:nn_hire_main/network/response_model.dart';

class AuthRepo {
  static Future<ResponseModel> login({
    required String email,
    required String password,
  }) async {
    final dioClient = DioClient();

    final response = await dioClient.post(
      ApiEndpoints.login,
      data: {"email": email, "password": password, "userType": "candidate"},
    );

    // Parse JSON into your model
    return ResponseModel.fromJson(response.data as Map<String, dynamic>);
  }

  static Future SignUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
  }) async {
    DioClient dioClient = DioClient();

    final Response response = await dioClient.post(
      ApiEndpoints.signUp,
      data: {
        "email": email,
        "firstname": firstName,
        "lastname": lastName,
        "password": password,
        "phoneno": phone,
        "userType": "candidate",
      },
    );

    return ResponseModel.fromJson(response.data as Map<String, dynamic>);
  }
}
