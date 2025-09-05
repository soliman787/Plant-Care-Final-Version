import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:plant_care_pre_release/features/auth/data/repos/auth_repo.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final AuthRepo authRepo;

  ProfileCubit(this.authRepo) : super(ProfileInitial());

  Future<void> signOut() async {
    emit(ProfileLoading());
    try {
      await authRepo.signOut();
      emit(ProfileSignOutSuccess());
    } catch (e) {
      emit(ProfileFailure(e.toString()));
    }
  }

  Future<void> updateProfile({
    String? name,
    String? image,
  }) async {
    emit(ProfileLoading());
    try {
      await authRepo.updateProfile(
        name: name,
        image: image,
      );
      emit(ProfileUpdateSuccess());
    } catch (e) {
      emit(ProfileFailure(e.toString()));
    }
  }
} 