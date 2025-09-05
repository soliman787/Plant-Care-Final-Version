import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:plant_care_pre_release/features/auth/data/models/user_model.dart';
import 'package:plant_care_pre_release/features/auth/data/repos/auth_repo.dart';

part 'current_user_state.dart';

class CurrentUserCubit extends Cubit<CurrentUserState> {
  final AuthRepo authRepo;

  CurrentUserCubit(this.authRepo) : super(CurrentUserInitial());

  Future<void> getCurrentUser() async {
    emit(CurrentUserLoading());
    try {
      final user = await authRepo.getCurrentUser();
      if (user == null) {
        emit(CurrentUserFailure('No user found'));
        return;
      }
      emit(CurrentUserSuccess(user));
    } catch (e) {
      emit(CurrentUserFailure(e.toString()));
    }
  }
} 