import 'package:rallyup/domain/entities/court_entity.dart';
import 'package:rallyup/domain/repositories/court_repository.dart';
import 'package:rallyup/data/models/court_model.dart';
import 'package:rallyup/supabase/supabase_config.dart';

class CourtRepositoryImpl implements CourtRepository {

  @override
  Future<List<CourtEntity>> getAllCourts() async {
    final courts = await SupabaseService.select('courts');
    return courts.map((json) => CourtModel.fromJson(json)).toList();
  }

  @override
  Future<CourtEntity?> getCourtById(String courtId) async {
    try {
      final courtData = await SupabaseService.selectSingle(
        'courts',
        filters: {'id': courtId},
      );
      return courtData != null ? CourtModel.fromJson(courtData) : null;
    } catch (e) {
      return null;
    }
  }
}
