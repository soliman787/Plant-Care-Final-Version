part of 'crops_georaphy_map_cubit.dart';

@immutable
sealed class CropsGeographyMapState {}

final class CropsGeographyMapInitial extends CropsGeographyMapState {}
final class CropsGeographyMapLoading extends CropsGeographyMapState {}
final class CropsGeographyMapLoaded extends CropsGeographyMapState {
  final Position userPosition;
  final List<MapModel> policeStations;

  CropsGeographyMapLoaded({required this.userPosition, required this.policeStations});

  List<Object?> get props => [userPosition, policeStations];

}
final class CropsGeographyMapError extends CropsGeographyMapState {
  final String message;

  CropsGeographyMapError(this.message);

  List<Object?> get props => [message];
}
