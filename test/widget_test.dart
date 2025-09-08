// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:simple_dating_app/main.dart';
import 'package:simple_dating_app/viewmodels/discover_viewmodel.dart';
import 'package:simple_dating_app/viewmodels/matches_viewmodel.dart';
import 'package:simple_dating_app/viewmodels/profile_viewmodel.dart';

void main() {
  group('Simple Dating App Tests', () {
    testWidgets('应用程序启动测试', (WidgetTester tester) async {
      // 构建应用程序并触发一帧
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => DiscoverViewModel()),
            ChangeNotifierProvider(create: (_) => MatchesViewModel()),
            ChangeNotifierProvider(create: (_) => ProfileViewModel()),
          ],
          child: const MyApp(),
        ),
      );

      // 验证底部导航栏存在
      expect(find.text('Discover'), findsWidgets);
      expect(find.text('Matches'), findsWidgets);
      expect(find.text('Profile'), findsWidgets);
    });

    testWidgets('底部导航切换测试', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => DiscoverViewModel()),
            ChangeNotifierProvider(create: (_) => MatchesViewModel()),
            ChangeNotifierProvider(create: (_) => ProfileViewModel()),
          ],
          child: const MyApp(),
        ),
      );

      // 点击 Matches 标签
      await tester.tap(find.text('Matches'));
      await tester.pumpAndSettle();

      // 验证页面切换成功
      expect(find.text('Matches'), findsWidgets);

      // 点击 Profile 标签
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      // 验证页面切换成功
      expect(find.text('Profile'), findsWidgets);
    });

    testWidgets('Discover页面加载测试', (WidgetTester tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => DiscoverViewModel()),
            ChangeNotifierProvider(create: (_) => MatchesViewModel()),
            ChangeNotifierProvider(create: (_) => ProfileViewModel()),
          ],
          child: const MyApp(),
        ),
      );

      // 等待数据加载
      await tester.pumpAndSettle();

      // 验证Discover页面元素存在
      expect(find.text('Discover'), findsWidgets);
    });
  });

  group('ViewModel Tests', () {
    test('DiscoverViewModel 初始化测试', () {
      final viewModel = DiscoverViewModel();

      // 验证初始状态
      expect(viewModel.users, isEmpty);
      expect(viewModel.currentIndex, 0);
      expect(viewModel.isLoading, false);
      expect(viewModel.currentUser, null);
    });

    test('DiscoverViewModel 数据加载测试', () {
      final viewModel = DiscoverViewModel();

      // 初始化数据
      viewModel.initData();

      // 验证数据加载后的状态
      expect(viewModel.users, isNotEmpty);
      expect(viewModel.currentUser, isNotNull);
      expect(viewModel.isLoading, false);
    });

    test('MatchesViewModel 初始化测试', () {
      final viewModel = MatchesViewModel();

      // 验证初始状态
      expect(viewModel.newMatches, isEmpty);
      expect(viewModel.allMatches, isEmpty);
      expect(viewModel.isLoading, false);
    });

    test('MatchesViewModel 数据加载测试', () {
      final viewModel = MatchesViewModel();

      // 初始化数据
      viewModel.initData();

      // 验证数据加载后的状态
      expect(viewModel.newMatches, isNotEmpty);
      expect(viewModel.allMatches, isNotEmpty);
      expect(viewModel.isLoading, false);
    });

    test('ProfileViewModel 初始化测试', () {
      final viewModel = ProfileViewModel();

      // 验证初始状态
      expect(viewModel.currentUser, null);
      expect(viewModel.isLoading, false);
    });

    test('ProfileViewModel 数据加载测试', () {
      final viewModel = ProfileViewModel();

      // 初始化数据
      viewModel.initData();

      // 验证数据加载后的状态
      expect(viewModel.currentUser, isNotNull);
      expect(viewModel.currentUser!.name, 'Rahul');
      expect(viewModel.isLoading, false);
    });
  });
}
