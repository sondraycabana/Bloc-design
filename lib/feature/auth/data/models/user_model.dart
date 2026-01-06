import '../../domain/entities/user.dart';
import '../../domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required super.accessToken,
    required super.expiresInMinutes,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      accessToken: json["access_token"] ?? "",
      expiresInMinutes: json["expires_in_minutes"] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "access_token": accessToken,
      "expires_in_minutes": expiresInMinutes,
    };
  }
}



// import '../../domain/entities/user.dart';
//
// class UserModel extends User {
//   final String token;
//
//   UserModel({
//     required super.id,
//     required super.email,
//     required this.token,
//   });
//
//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       id: json['id'].toString(),
//       email: json['email'],
//       token: json['token'],
//     );
//   }
//
//   UserModel copyWith({String? token}) {
//     return UserModel(
//       id: id,
//       email: email,
//       token: token ?? this.token,
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       "id": id,
//       "email": email,
//       "token": token,
//     };
//   }
// }
