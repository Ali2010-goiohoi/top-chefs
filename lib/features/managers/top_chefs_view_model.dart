import 'package:flutter/cupertino.dart';
import '../../data/models/top_chefs_model.dart';
import '../../data/repository/top_chef_repository.dart';

class TopChefsViewModel extends ChangeNotifier {
  final TopChefRepository _chefRepo;

  TopChefsViewModel({required TopChefRepository chefRepo})
      : _chefRepo = chefRepo {
    fetchTopChefs();
  }

  String? chefsError;
  bool isChefsLoading = true;
  List<TopChef> chefs = [];

  Future<void> fetchTopChefs() async {
    isChefsLoading = true;
    notifyListeners();

    final result = await _chefRepo.getAll();

    result.fold(
          (error) => chefsError = error.toString(),
          (value) => chefs = value,
    );

    isChefsLoading = false;
    notifyListeners();
  }
}
