import '../models/item_model.dart';

class HomeService {
  // Simulated API fetch with async delay
  Future<List<ItemModel>> fetchItems() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return [
      ItemModel(
        id: '1',
        title: 'Flutter Architecture Plan',
        description: 'Establish domain-driven directory layout and Riverpod/Provider state management.',
        isCompleted: true,
      ),
      ItemModel(
        id: '2',
        title: 'GoRouter Deep Linking',
        description: 'Configure declarative navigation routes and nested screen hierarchies.',
        isCompleted: false,
      ),
      ItemModel(
        id: '3',
        title: 'Material 3 Theming',
        description: 'Implement dynamic light and dark color schemes with custom typography.',
        isCompleted: false,
      ),
    ];
  }
}
