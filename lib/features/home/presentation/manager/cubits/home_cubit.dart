import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_care_pre_release/features/home/presentation/manager/cubits/home_state.dart';
import '../../../data/repos/home_repo.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo homeRepo;

  HomeCubit(this.homeRepo) : super(HomeInitial());

  Future<void> getWeather(double lat, double lon) async {
    emit(HomeLoading());
    try {
      final weather = await homeRepo.getWeather(lat, lon);
      emit(HomeSuccess(weather));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
} 