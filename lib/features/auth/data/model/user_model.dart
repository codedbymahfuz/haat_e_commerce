import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.uid,
    required super.email,
    required super.name,
    required super.image,
    super.provider,
  });

  factory UserModel.fromMap(Map<String, dynamic> json) {
    return UserModel(
      uid: json["uid"] ?? "",
      email: json["email"] ?? "",
      name: json["name"] ?? '',
      image: json["image"] ?? '',
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {"uid": uid, "email": email, "name": name, "image": image};
  }
}
