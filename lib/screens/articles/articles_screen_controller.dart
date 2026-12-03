import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/content_models.dart';
import '../../data/services/content_service.dart';
import '../../data/session_controller.dart';

class ArticlesScreenController extends GetxController {
  int filterIndex = 0;
  String query = '';
  List<ArticleModel> articles = List.of(_seed);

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
      isSaved: false,
    ),
    ArticleModel(
      id: 'demo-3',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      readTime: 'Tax Deductions · 7 min read',
      isSaved: true,
    ),
    ArticleModel(
      id: 'demo-4',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      readTime: 'Tax Deductions · 7 min read',
      isSaved: true,
    ),
    ArticleModel(
      id: 'demo-5',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      readTime: 'Tax Deductions · 7 min read',
      isSaved: true,
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) {
      loadArticles();
    }
  }

  Future<void> loadArticles() async {
    try {
      final list = await ContentService.listArticles(search: query.trim());
      if (list.isNotEmpty) {
        articles = list;
        update();
      }
    } catch (_) {}
  }

  Future<void> toggleSave(int index) async {
    final item = articles[index];
    articles[index] = ArticleModel(
      id: item.id,
      title: item.title,
      category: item.category,
      readTime: item.readTime,
      summary: item.summary,
      content: item.content,
      isSaved: !item.isSaved,
    );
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
