import 'package:ecommerce_app/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity{

    String? role;
    UserModel({
      super.name,
      super.email,
      this.role
});


  UserModel.fromJson(dynamic json) {
    name = json['name'];
    email = json['email'];
    role = json['role'];
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? role,
  }) =>
      UserModel(
        name: name ?? this.name,
        email: email ?? this.email,
        role: role ?? this.role,
  );


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['email'] = email;
    map['role'] = role;
    return map;
  }

}