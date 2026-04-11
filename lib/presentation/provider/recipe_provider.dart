import 'package:flutter/foundation.dart';
import '../../data/service/api_service.dart';
import '../../domain/entities/recipe.dart';


class RecipeProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Recipe> _categoryRecipes = [];
  List<Recipe> get categoryRecipes => _categoryRecipes;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Recipe> _searchResults = [];
  List<Recipe> get searchResults => _searchResults;

  Future<void> fetchRecipesByCategory(String category) async {
    _isLoading = true;
    notifyListeners();
    try {
      _categoryRecipes = await _apiService.getRecipesByCategory(category);
      if (kDebugMode) {
        print(
        'Fetched ${_categoryRecipes.length} recipes for category: $category',
      );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching recipes: $e');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchRecipes(String query) async {
    _isLoading = true;
    notifyListeners();
    try {
      _searchResults = await _apiService.searchRecipes(query);
    } catch (e) {
      if (kDebugMode) {
        print('Error searching recipes: $e');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearSearchResults() {
    _searchResults = [];
    notifyListeners();
  }
}