import '../../../../core/errors/server_exception.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';



abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final json = await client.post("/login", {
        "email": email,
        "password": password,
      });

      print("LOGIN RESPONSE: $json");

      return UserModel.fromJson(json);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<UserModel> register(String email, String password) async {
    try {
      final json = await client.post("/signup", {
        "email": email,
        "password": password,
      });

      return UserModel.fromJson(json);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}


// abstract class AuthRemoteDataSource {
//   Future<UserModel> login(String email, String password);
//   Future<UserModel> register(String email, String password);
// }
//
// class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
//   final ApiClient client;
//
//   AuthRemoteDataSourceImpl({required this.client});
//
//   @override
//   Future<UserModel> login(String email, String password) async {
//     try {
//       final json = await client.post("/login", {
//         "email": email,
//         "password": password,
//       });
//
//       print("LOGIN RESPONSE: $json");
//
//       return UserModel.fromJson(json);
//     } catch (e) {
//       throw ServerException(message: e.toString());
//     }
//   }
//
//   // @override
//   // Future<UserModel> login(String email, String password) async {
//   //   try {
//   //     final json = await client.post("/login", {
//   //       "email": email,
//   //       "password": password,
//   //     });
//   //
//   //     return UserModel.fromJson(json);
//   //   } catch (e) {
//   //     throw ServerException(message: e.toString());
//   //   }
//   // }
//
//
//   @override
//   Future<UserModel> register(String email, String password) async {
//     try {
//       final json = await client.post("/signup", {
//         "email": email,
//         "password": password,
//       });
//       return UserModel.fromJson(json);
//     } catch (e) {
//       throw ServerException(message: e.toString());
//     }
//   }
//
// }
