import 'package:flutter/foundation.dart';
import '../models/plant_model.dart';
import '../core/mock_data.dart';

class PlantProvider with ChangeNotifier {
  List<Plant> _plants = [];
  List<Plant> _favorites = [];
  List<String> _recentSearches = [];

  List<Plant> get plants => _plants;
  List<Plant> get favorites => _favorites;
  List<String> get recentSearches => _recentSearches;

  PlantProvider() {
    _loadData();
  }

  void _loadData() {
    _plants = MockData.getPlants();
    _recentSearches = MockData.getRecentSearches();
    notifyListeners();
  }

  List<Plant> searchPlants(String query) {
    if (query.isEmpty) return [];
    return _plants
        .where((plant) =>
            plant.name.toLowerCase().contains(query.toLowerCase()) ||
            plant.scientificName.toLowerCase().contains(query.toLowerCase()) ||
            plant.categories.any((cat) =>
                cat.toLowerCase().contains(query.toLowerCase())))
        .toList();
  }

  void toggleFavorite(Plant plant) {
    if (_favorites.contains(plant)) {
      _favorites.remove(plant);
    } else {
      _favorites.add(plant);
    }
    notifyListeners();
  }

  bool isFavorite(Plant plant) {
    return _favorites.contains(plant);
  }

  void addSearch(String search) {
    if (!_recentSearches.contains(search)) {
      _recentSearches.insert(0, search);
      if (_recentSearches.length > 10) {
        _recentSearches.removeLast();
      }
      notifyListeners();
    }
  }

  void clearRecentSearches() {
    _recentSearches.clear();
    notifyListeners();
  }

  List<Plant> getFeaturedPlants() {
    return _plants.take(3).toList();
  }

  List<Plant> getPopularPlants() {
    return _plants..sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
  }

  List<Plant> getPlantsByCategory(String category) {
    return _plants
        .where((plant) => plant.categories.contains(category))
        .toList();
  }
}
