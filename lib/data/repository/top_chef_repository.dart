import '../../core/api_client.dart';
import '../../core/result.dart';
import '../models/top_chefs_model.dart';

class TopChefRepository {
  TopChefRepository({required ApiClient client}) : _client = client;
  final ApiClient _client;

  List<TopChef> _chefs = [];

  Future<Result<List<TopChef>>> getAll() async {
    if (_chefs.isNotEmpty) return Result.ok(_chefs);
    var response = await _client.get<List>('/top-chefs/list');

    return response.fold(
          (error) => Result.error(error),
          (value) {
        _chefs = value.map((x) => TopChef.fromJson(x)).toList();
        return Result.ok(_chefs);
      },
    );
  }
}
