import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:plant_care_pre_release/features/auth/data/models/user_model.dart';
import 'package:plant_care_pre_release/features/auth/data/repos/auth_repo.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  final AuthRepo authRepo;

  SignInCubit(this.authRepo) : super(SignInInitial());

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    emit(SignInLoading());
    try {
      final user = await authRepo.signIn(
        email: email,
        password: password,
      );

      if (user == null) {
        emit(SignInFailure('Invalid email or password'));
        return;
      }

      emit(SignInSuccess(user));
    } catch (e) {
      emit(SignInFailure(e.toString()));
    }
  }
}
