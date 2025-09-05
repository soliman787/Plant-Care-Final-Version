import 'package:bloc/bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:meta/meta.dart';
import 'package:plant_care_pre_release/features/crops_map/data/repos/crops_map_repo.dart';

import '../../../../../core/services/geo_location_services.dart';
import '../../../data/models/map_model.dart';

part 'crops_georaphy_map_state.dart';

class CropsGeographyMapCubit extends Cubit<CropsGeographyMapState> {
  CropsGeographyMapCubit(this.geolocationService, this.cropsMapRepo) : super(CropsGeographyMapInitial());
  final GeolocationService geolocationService;
  final CropsMapRepo cropsMapRepo;

  Future<void> loadMapData() async {
    try {
      emit(CropsGeographyMapLoading());

      // Fetch user location
      final Position position = await geolocationService.getCurrentLocation();

      // Fetch police stations
      final stations = await cropsMapRepo.getMap();

      emit(CropsGeographyMapLoaded(userPosition: position, policeStations: stations));
    } catch (e) {
      emit(CropsGeographyMapError("Failed to load map data: $e.toString()"));
    }
  }
}
