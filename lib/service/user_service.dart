import 'package:auth_flow/model/user_model.dart';
import 'package:auth_flow/service/login_service.dart';
import 'package:dio/dio.dart';

Future<UserModel> getUser() async {
  Dio dio = Dio();
  try {
    Response response = await dio.get("https://dummyjson.com/auth/me",
    options: Options(
      headers: {
        "Authorization":token
      }
    )
    );
    UserModel user = UserModel.fromMap(response.data);
    return user;
  } catch (e) {
    print(e);
    rethrow;
  }
}
