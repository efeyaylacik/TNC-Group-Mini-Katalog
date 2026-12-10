class Product {
  final int id;
  final String name, image, description, tagline;
  final int priceTry;
  final Map<String, dynamic> specs;

  Product.fromJson(Map<String, dynamic> json)
    : id = json['id'],
      name = json['name'],
      image = json['image'],
      description = json['description'],
      tagline = json['tagline'] ?? '',
      priceTry = (json['price'] as num?)?.toInt() ?? json['priceTry'] as int,
      specs = json['specs'];

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'tagline': tagline,
    'description': description,
    'price': priceTry,
    'currency': 'TRY',
    'image': image,
    'specs': specs,
  };

  String get formattedPrice =>
      '${priceTry.toString().replaceAllMapped(RegExp(r'(?<=\d)(?=(\d{3})+$)'), (_) => '.')} ₺';
}
