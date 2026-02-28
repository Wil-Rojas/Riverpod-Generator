import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Riverpod Generator Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const ArchitectureDemoScreen(),
    );
  }
}

class ArchitectureDemoScreen extends ConsumerWidget {
  const ArchitectureDemoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final message = ref.watch(welcomeMessageProvider);
    final count = ref.watch(counterProvider);
    final productsAsync = ref.watch(productListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod Generator Demo'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Provider Simple
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.indigo.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(message),
            ),
            const SizedBox(height: 20),
            
            // Contador
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text('Valor: $count', style: const TextStyle(fontSize: 32)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () => ref.read(counterProvider.notifier).decrement(),
                        child: const Text('-'),
                      ),
                      ElevatedButton(
                        onPressed: () => ref.read(counterProvider.notifier).reset(),
                        child: const Text('Reset'),
                      ),
                      ElevatedButton(
                        onPressed: () => ref.read(counterProvider.notifier).increment(),
                        child: const Text('+'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            
            // Lista de Productos
            const Text("Productos:"),
            Expanded(
              child: productsAsync.when(
                data: (products) => ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (ctx, index) => ListTile(
                    title: Text(products[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => ref.read(productListProvider.notifier).removeProduct(index),
                    ),
                  ),
                ),
                error: (err, stack) => Center(child: Text('Error: $err')),
                loading: () => const Center(child: CircularProgressIndicator()),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final second = DateTime.now().second;
          ref.read(productListProvider.notifier).addProduct("Producto $second");
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}