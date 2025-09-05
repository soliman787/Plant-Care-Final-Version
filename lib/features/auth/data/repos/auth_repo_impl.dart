import 'package:plant_care_pre_release/core/networking/supabase_service.dart';
import 'package:plant_care_pre_release/features/auth/data/models/user_model.dart';
import 'package:plant_care_pre_release/features/auth/data/repos/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {


  final supabase = SupabaseService.instance.client;


  @override
  Future<UserModel?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        return null;
      }

      final userData = await supabase
          .from('users')
          .select()
          .eq('email', email)
          .single();

      return UserModel.fromJson(userData);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserModel?> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final authResponse = await supabase.auth.signUp(
        email: email,
        password: password,
      );

      if (authResponse.user == null) {
        return null;
      }

      final newUser = UserModel(
        name: name,
        email: email,
      );

      await supabase.from('users').insert(newUser.toJson());
      return newUser;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> isEmailExists(String email) async {
    try {
      final response = await supabase
          .from('users')
          .select()
          .eq('email', email)
          .single();
      return response.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final currentUser = supabase.auth.currentUser;
      if (currentUser == null || currentUser.email == null) {
        return null;
      }

      final userData = await supabase
          .from('users')
          .select()
          .eq('email', currentUser.email!)
          .single();

      return UserModel.fromJson(userData);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await supabase.auth.signOut();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateProfile({
    String? name,
    String? image,
  }) async {
    try {
      final currentUser = supabase.auth.currentUser;
      if (currentUser == null || currentUser.email == null) {
        throw Exception('No user logged in');
      }

      final updates = <String, dynamic>{};
      if (name != null) updates['name'] = name;
      if (image != null) updates['image'] = image;

      await supabase
          .from('users')
          .update(updates)
          .eq('email', currentUser.email!);
    } catch (e) {
      rethrow;
    }
  }
} 