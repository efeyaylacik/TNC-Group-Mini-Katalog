import 'package:flutter/material.dart';

import '../models/product.dart';

class Basket extends ChangeNotifier {
  final quantities = <Product, int>{};
  int get count => quantities.values.fold(0, (a, b) => a + b);
  int get total =>
      quantities.entries.fold(0, (sum, e) => sum + e.key.priceTry * e.value);
  void clear() {
    quantities.clear();
    notifyListeners();
  }

  void change(Product p, int delta) {
    final next = (quantities[p] ?? 0) + delta;
    if (next <= 0) {
      quantities.remove(p);
    } else {
      quantities[p] = next;
    }
    notifyListeners();
  }
}

class BasketButton extends StatelessWidget {
  const BasketButton(this.basket, {super.key});
  final Basket basket;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: basket,
    builder: (_, child) => IconButton(
      tooltip: 'Sepet, ${basket.count} ürün',
      onPressed: () => Navigator.pushNamed(context, '/basket'),
      icon: Badge.count(
        count: basket.count,
        isLabelVisible: basket.count > 0,
        child: const Icon(Icons.shopping_bag_outlined),
      ),
    ),
  );
}

class Catalog extends StatefulWidget {
  const Catalog(this.products, this.basket, {super.key});
  final List<Product> products;
  final Basket basket;
  @override
  State<Catalog> createState() => _CatalogState();
}

class _CatalogState extends State<Catalog> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final products = widget.products
        .where((p) => p.name.toLowerCase().contains(query.trim().toLowerCase()))
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürünler'),
        actions: [BasketButton(widget.basket)],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                onChanged: (value) => setState(() => query = value),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  labelText: 'Ürün ara',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: products.isEmpty
                  ? const Center(child: Text('Eşleşen ürün bulunamadı.'))
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 500,
                        mainAxisExtent:
                            154 + MediaQuery.textScalerOf(context).scale(18),
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: products.length,
                      itemBuilder: (_, i) {
                        final p = products[i];
                        return Card(
                          color: const Color(0xfffffff9),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                          margin: EdgeInsets.zero,
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => Navigator.pushNamed(
                              context,
                              '/detail',
                              arguments: p,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 118,
                                    height: double.infinity,
                                    child: DecoratedBox(
                                      decoration: const BoxDecoration(
                                        color: Color(0xffffe7d4),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Image.asset(
                                          p.image,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          p.tagline.toUpperCase(),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 10,
                                            letterSpacing: 1.1,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 7),
                                        Text(
                                          p.name,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 17,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          p.formattedPrice,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(
                                    Icons.arrow_outward_rounded,
                                    size: 19,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class Detail extends StatelessWidget {
  const Detail(this.product, this.basket, {super.key});
  final Product product;
  final Basket basket;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Ürün detayı'),
      actions: [BasketButton(basket)],
    ),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          height: 290,
          decoration: BoxDecoration(
            color: const Color(0xffffe2d2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Image.asset(product.image, fit: BoxFit.contain),
          ),
        ),
        const SizedBox(height: 20),
        Text(product.name, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        Text(product.description),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          children: product.specs.entries
              .map((e) => Chip(label: Text('${e.value}')))
              .toList(),
        ),
      ],
    ),
    bottomNavigationBar: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FilledButton.icon(
          icon: const Icon(Icons.add_shopping_cart),
          label: Text('Sepete ekle · ${product.formattedPrice}'),
          onPressed: () {
            basket.change(product, 1);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text('${product.name} sepete eklendi.')),
              );
          },
        ),
      ),
    ),
  );
}

class BasketPage extends StatelessWidget {
  const BasketPage(this.basket, {super.key});
  final Basket basket;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Sepetim')),
    body: ListenableBuilder(
      listenable: basket,
      builder: (_, child) => basket.count == 0
          ? const Center(child: Text('Sepetiniz boş.'))
          : SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: basket.quantities.entries
                          .map(
                            (e) => ListTile(
                              leading: Image.asset(e.key.image, width: 44),
                              title: Text(e.key.name),
                              subtitle: Text(e.key.formattedPrice),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    tooltip: 'Bir azalt',
                                    icon: const Icon(Icons.remove),
                                    onPressed: () => basket.change(e.key, -1),
                                  ),
                                  Text('${e.value}'),
                                  IconButton(
                                    tooltip: 'Bir artır',
                                    icon: const Icon(Icons.add),
                                    onPressed: () => basket.change(e.key, 1),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          title: const Text('Toplam'),
                          trailing: Text(
                            '${basket.total.toString().replaceAllMapped(RegExp(r'(?<=\d)(?=(\d{3})+$)'), (_) => '.')} ₺',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            icon: const Icon(Icons.check_circle_outline),
                            label: const Text('Satın al'),
                            onPressed: () async {
                              final buy = await showDialog<bool>(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('Siparişi tamamla?'),
                                  content: Text(
                                    'Demo sipariş tutarı ${basket.total} ₺. Bu satın alma simülasyonudur.',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: const Text('Vazgeç'),
                                    ),
                                    FilledButton(
                                      onPressed: () =>
                                          Navigator.pop(context, true),
                                      child: const Text('Onayla'),
                                    ),
                                  ],
                                ),
                              );
                              if (buy == true) {
                                basket.clear();
                                if (context.mounted)
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Demo sipariş tamamlandı.'),
                                    ),
                                  );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    ),
  );
}
