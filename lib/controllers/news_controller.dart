import 'dart:convert';
import 'dart:math';

import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:news_app/models/news_response_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/utils/constants.dart';

class NewsController extends GetxController {
  final NewsService _service = NewsService();

  var title = 'Judul Berita'.obs;

  var _isLoading = false.obs;
  final _articles = <Article>[].obs;
  final _error = ''.obs;
  final _selectedCategory = 'general'.obs;

  bool get isLoading => _isLoading.value;
  List<Article> get articles => _articles.value;
  String get error => _error.value;
  String get selectedCategory => _selectedCategory.value;
  List<String> get categories => Constants.categories;

  @override
  void onInit() {
    super.onInit();
    fetchNews();
  }

  Future<void> fetchNews({String? category}) async {
    try {
      _isLoading.value = true;
      _error.value = '';

      final response = await _service.getTopHeadLines(category: category ?? _selectedCategory.value,);

      _articles.value = response.articles ?? [];
    } catch (e) {
      _error.value = e.toString();

      Get.snackbar('Error', 'Field to load the news ${e.toString()}',
      snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> refreshNews() async {
    await fetchNews();
  }

  void selectCategory(String category) {
    _selectedCategory.value = category;
    fetchNews(category: category);
  }

  Future<void> searchNews (String query) async {
    if (query.isEmpty) return;

    try {
      _isLoading.value = true;
      _error.value = '';

      final response = await _service.searchNews(query: query);
      _articles.value = response.articles ?? [];
      
    } catch (e) {
      _error.value = e.toString();

      Get.snackbar(
      'Error',
      'Failed to search news: ${e.toString()}',
      snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
    }
  }
