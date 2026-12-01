import 'package:atlas_mobile_pi1/features/workouts/data/templates_repository.dart';

/// Facade sobre [TemplatesRepository] com broadcast cache por userId.
class TemplatesService {
  TemplatesService(this._repository);

  final TemplatesRepository _repository;

  final Map<String, Stream<List<WorkoutTemplate>>> _watchCache = {};

  Stream<List<WorkoutTemplate>> watchUserTemplates(String userId) {
    return _watchCache.putIfAbsent(
      userId,
      () => _repository.watchUserTemplates(userId).asBroadcastStream(
            onCancel: (_) => _watchCache.remove(userId),
          ),
    );
  }

  Future<WorkoutTemplate?> getById(String id) => _repository.getById(id);

  Future<String> save(WorkoutTemplate template) => _repository.save(template);

  Future<void> delete(String id) => _repository.delete(id);

  void clearCache() => _watchCache.clear();
}
