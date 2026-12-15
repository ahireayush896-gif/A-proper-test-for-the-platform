import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_mobile_app/features/home/models/item_model.dart';
import 'package:flutter_mobile_app/features/home/viewmodels/home_viewmodel.dart';
import 'package:flutter_mobile_app/features/home/services/home_service.dart';
import 'package:flutter_mobile_app/features/home/views/home_screen.dart';

class MockHomeService extends HomeService {
  @override
  Future<List<ItemModel>> fetchItems() async {
    return [
      ItemModel(
        id: 'test-1',
        title: 'Test Task 1',
        description: 'Test Description 1',
        isCompleted: false,
      ),
    ];
  }
}

void main() {
  group('HomeViewModel Tests', () {
    test('Initial state is empty and not loading', () {
      final viewModel = HomeViewModel(homeService: MockHomeService());
      expect(viewModel.items, isEmpty);
      expect(viewModel.isLoading, isFalse);
    });

    test('Load items populates items list successfully', () async {
      final viewModel = HomeViewModel(homeService: MockHomeService());
      await viewModel.loadItems();

      expect(viewModel.items.length, 1);
      expect(viewModel.items.first.title, 'Test Task 1');
      expect(viewModel.isLoading, isFalse);
    });

    test('Toggle item completion updates status correctly', () async {
      final viewModel = HomeViewModel(homeService: MockHomeService());
      await viewModel.loadItems();

      expect(viewModel.items.first.isCompleted, isFalse);
      viewModel.toggleItemCompletion('test-1');
      expect(viewModel.items.first.isCompleted, isTrue);
    });

    test('Add item appends new item to list', () async {
      final viewModel = HomeViewModel(homeService: MockHomeService());
      await viewModel.loadItems();

      viewModel.addItem('New Task', 'New Desc');
      expect(viewModel.items.length, 2);
      expect(viewModel.items.last.title, 'New Task');
    });
  });

  group('HomeScreen Widget Tests', () {
    testWidgets('HomeScreen renders tasks correctly', (WidgetTester tester) async {
      final viewModel = HomeViewModel(homeService: MockHomeService());

      await tester.pumpWidget(
        ChangeNotifierProvider<HomeViewModel>.value(
          value: viewModel,
          child: const MaterialApp(
            home: HomeScreen(),
          ),
        ),
      );

      // Trigger post-frame callback
      await tester.pumpAndSettle();

      expect(find.text('Flutter Mobile Dashboard'), findsOneWidget);
      expect(find.text('Test Task 1'), findsOneWidget);
      expect(find.text('Test Description 1'), findsOneWidget);
    });
  });
}
