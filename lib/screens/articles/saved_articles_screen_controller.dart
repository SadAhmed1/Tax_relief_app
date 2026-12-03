import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/content_models.dart';
import '../../data/services/content_service.dart';
import '../../data/session_controller.dart';

class SavedArticlesScreenController extends GetxController {
  SavedArticlesScreenController({this.empty = false})
      : saved = empty ? [] : List.of(_seed);

  static const _seed = [
    ArticleModel(
      id: 'demo-1',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      readTime: 'Tax Deductions · 7 min read',
      isSaved: true,
    ),
    ArticleModel(
      id: 'demo-2',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      readTime: 'Tax Deductions · 7 min read',
      isSaved: true,
    ),
    ArticleModel(
      id: 'demo-3',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      readTime: 'Tax Deductions · 7 min read',
      isSaved: true,
    ),
  ];

  final bool empty;
  int filterIndex = 0;
  String query = '';
  List<ArticleModel> saved;

  @override
  void onInit() {
    super.onInit();
    if (!empty && SessionController.to.isLoggedIn) {
      loadSaved();
    }
  }

  Future<void> loadSaved() async {
    try {
      final list = await ContentService.listArticles(savedOnly: true);
      saved = list;
      update();
    } catch (_) {}
  }

  Future<void> unsaveAt(int index) async {
    final item = saved.removeAt(index);
    update();
    if (!item.id.startsWith('demo-') && SessionController.to.isLoggedIn) {
      try {
        await ContentService.toggleSaveArticle(item.id);
      } catch (_) {}
    }
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }
}
