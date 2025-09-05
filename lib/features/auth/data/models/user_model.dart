class UserModel{
  String? id;
  String? name;
  String? email;
  String? image;
  String? created_at;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.image,
    this.created_at,
});

  Map<String,dynamic> toJson(){
    return {
      'name': name,
      'email':email,
      'image':image,
    };
  }

  factory UserModel.fromJson(Map<String,dynamic> json){
    return UserModel(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      email: json['email']?.toString(),
      image: json['image']?.toString(),
      created_at: json['created_at']?.toString(),
    );
  }

}