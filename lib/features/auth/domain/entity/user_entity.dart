class UserEntity { 
  final String uid;
  final String? email;
  final String name;
  final String image;
  final String? provider;

  UserEntity({
    required this.uid,
    required this.email,
    required this.name,
    required this.image,
    this.provider, 
   
  });

  factory UserEntity.fromMap(Map<String, dynamic> json) {
    return UserEntity(
      uid: json["uid"] ?? "",
      email: json["email"] ?? "",
      name: json["name"] ?? '',
      image: json["image"] ?? '',
      
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "email": email,
      "name": name,
      "image": image,
     
    };
  }

  // String get firstName {
  //   if (name.isEmpty) {
  //     return "";
  //   }
  //   final parts = name.trim().split(RegExp(r'\s+'));
  //   final prefixes = ['md', 'md.', 'mohammad', 'muhammad', 'mst', 'mst.'];

  //   if (parts.length > 1 && prefixes.contains(parts.first.toLowerCase())) {
  //     return parts[1];
  //   }
  //   return parts.first;
  // }

  // String get initialName =>
  //     firstName.isNotEmpty ? firstName[0].toUpperCase() : "";
}