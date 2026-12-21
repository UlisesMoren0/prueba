class Product {
  const Product({
    required this.id,
    required this.code,
    this.name,
    this.price,
    required this.stockLabel,
  });

  final int id;
  final String code;
  final String? name;
  final double? price;
  final String stockLabel;
}
