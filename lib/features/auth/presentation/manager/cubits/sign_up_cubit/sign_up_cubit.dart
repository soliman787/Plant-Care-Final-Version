import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:plant_care_pre_release/features/auth/data/models/user_model.dart';
import 'package:plant_care_pre_release/features/auth/data/repos/auth_repo.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final AuthRepo authRepo;

  SignUpCubit(this.authRepo) : super(SignUpInitial());

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(SignUpLoading());
    try {
      final emailExists = await authRepo.isEmailExists(email);
      if (emailExists) {
        emit(SignUpFailure('Email is already registered'));
        return;
      }

      final user = await authRepo.signUp(
        name: name,
        email: email,
        password: password,
      );

      if (user == null) {
        emit(SignUpFailure('Failed to create account'));
        return;
      }

      emit(SignUpSuccess(user));
    } catch (e) {
      emit(SignUpFailure(e.toString()));
    }
  }
}
