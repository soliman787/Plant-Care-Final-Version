import 'package:plant_care_pre_release/features/auth/data/models/user_model.dart';

abstract class AuthRepo {
  Future<UserModel?> signIn({
    required String email,
    required String password,
  });

  Future<UserModel?> signUp({
    required String name,
    required String email,
    required String password,
  });

  Future<bool> isEmailExists(String email);
  
  Future<UserModel?> getCurrentUser();

  Future<void> signOut();

  Future<void> updateProfile({
    String? name,
    String? image,
  });
} 