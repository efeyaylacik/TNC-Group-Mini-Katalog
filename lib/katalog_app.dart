import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'models/product.dart';
import 'screens/catalog.dart';

class KatalogApp extends StatefulWidget {
  const KatalogApp({super.key});
  @override
  State<KatalogApp> createState() => _KatalogAppState();
}

class _KatalogAppState extends State<KatalogApp> {
  final basket = Basket();
  late final products = rootBundle
      .loadString('assets/products.json')
      .then(
        (raw) => (jsonDecode(raw) as List)
            .map((item) => Product.fromJson(item))
            .toList(),
      );
  @override
  void dispose() {
    basket.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Mini Katalog',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xffed654d),
        brightness: Brightness.light,
        surface: const Color(0xfffff8f1),
      ),
      scaffoldBackgroundColor: const Color(0xfffff8f1),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xfffff8f1),
        elevation: 0,
      ),
      fontFamily: 'SpaceGrotesk',
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    ),
    routes: {
      '/': (context) => Scaffold(
        appBar: AppBar(
          title: const Text('Mini Katalog'),
          actions: [BasketButton(basket)],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                height: 210,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xfff26d61), Color(0xffffb45f)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 0,
                      bottom: -5,
                      child: Image.asset(
                        'assets/images/galaxy_s25.jpg',
                        height: 170,
                      ),
                    ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'YENİ SEZON  /  TEKNOLOJİ',
                        style: TextStyle(
                          color: Color(0xfffff4da),
                          letterSpacing: 1.3,
                        ),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: 190,
                        child: Text(
                          'Gününe iyi gelen teknoloji.',
                          style: TextStyle(
                            color: const Color(0xfffff1e3),
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'Teknoloji seçkisi',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 12),
              const Text('Günlük hayatına eşlik edecek ürünler.'),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/catalog'),
                icon: const Icon(Icons.grid_view_rounded),
                label: const Text('Ürünleri incele'),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'KISA BİR SEÇKİ',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.4,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Öne çıkanlar',
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/catalog'),
                    child: const Text('Tümünü gör  ↗'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 196,
                child: FutureBuilder<List<Product>>(
                  future: products,
                  builder: (context, state) {
                    if (!state.hasData) return const SizedBox.shrink();
                    final featured = state.requireData.take(4).toList();
                    return ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: featured.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final product = featured[index];
                        return SizedBox(
                          width: 164,
                          child: Material(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: () => Navigator.pushNamed(
                                context,
                                '/detail',
                                arguments: product,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        width: double.infinity,
                                        color: const Color(0xffffe4cc),
                                        padding: const EdgeInsets.all(8),
                                        child: Image.asset(
                                          product.image,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      product.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      product.formattedPrice,
                                      style: TextStyle(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      '/catalog': (_) => FutureBuilder<List<Product>>(
        future: products,
        builder: (_, state) {
          if (state.hasData) return Catalog(state.requireData, basket);
          return Scaffold(
            appBar: AppBar(title: const Text('Ürünler')),
            body: Center(
              child: state.hasError
                  ? const Text('Katalog verisi okunamadı.')
                  : const CircularProgressIndicator(),
            ),
          );
        },
      ),
      '/detail': (context) =>
          Detail(ModalRoute.of(context)!.settings.arguments as Product, basket),
      '/basket': (_) => BasketPage(basket),
    },
  );
}
