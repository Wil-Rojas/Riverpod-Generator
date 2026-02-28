import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'providers.g.dart';  // ← Este archivo SE GENERARÁ automáticamente

@riverpod
String welcomeMessage(Ref ref) {
  return '¡Bienvenido a la Arquitectura Reactiva Moderna!';
}

@riverpod
class Counter extends _$Counter {
  @override
  int build() => 0;

  void increment() => state++;
  void decrement() => state--;
  void reset() => state = 0;
}

@riverpod
class ProductList extends _$ProductList {
  @override
  Future<List<String>> build() async {
    await Future.delayed(const Duration(seconds: 2));
    return ['Manzana', 'Banana', 'Naranja', 'Uva', 'Pera'];
  }

  Future<void> addProduct(String item) async {
    final previousState = await future;
    state = const AsyncValue.loading();

    try {
      await Future.delayed(const Duration(seconds: 1));
      if (item.contains("error")) throw Exception("Error al guardar");
      state = AsyncValue.data([...previousState, item]);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> removeProduct(int index) async {
    final previousState = await future;
    state = const AsyncValue.loading();
    
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final newList = List<String>.from(previousState)..removeAt(index);
      state = AsyncValue.data(newList);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}