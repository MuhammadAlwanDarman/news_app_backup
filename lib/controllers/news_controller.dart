import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:news_app/models/news_response_model.dart';
import 'package:news_app/services/news_service.dart';

class NewsController extends GetxController {
  final NewsService service = NewsService();

  var title = 'Judul Berita'.obs;

  var _isLoading = false.obs;
  final _articles = <Article>[].obs;
  final _error = ''.obs;

  bool get isLoading => _isLoading.value;
  List<Article> get articles => _articles.value;
  String get error => _error.value;

  @override
  void onInit() {
    super.onInit();
    fetchNews();
  }

  Future fetchNews() async {
    try {
      _isLoading.value = true;
      _error.value = '';

      final response = await service.getTopHeadlines();

      _articles.value = response.articles ?? [];
    } catch (o) {
      _error.value = o.toString();

      Get.snackbar("Error", "Field to load the news ${o.toString()}");
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> refreshNews() async {
    await fetchNews();
  }
}