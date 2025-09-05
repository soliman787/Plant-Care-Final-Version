import '../models/map_model.dart';

abstract class CropsMapRepo {
  Future<List<MapModel>> getMap();
}