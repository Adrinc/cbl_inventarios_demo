class Product {
  final String id;
  final String sku;
  final String name;
  final String categoryId;
  final double price;
  final int stock;
  final int minStock; // Stock mínimo para alertas
  final String warehouseId;
  final String? description;
  final DateTime? lastUpdated;
  final String? imageUrl;

  Product({
    required this.id,
    required this.sku,
    required this.name,
    required this.categoryId,
    required this.price,
    required this.stock,
    this.minStock = 20,
    required this.warehouseId,
    this.description,
    this.lastUpdated,
    this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      sku: json['sku'] as String,
      name: json['name'] as String,
      categoryId: json['categoryId'] as String,
      price: (json['price'] as num).toDouble(),
      stock: json['stock'] as int,
      minStock: json['minStock'] as int? ?? 20,
      warehouseId: json['warehouseId'] as String,
      description: json['description'] as String?,
      lastUpdated: json['lastUpdated'] != null
          ? DateTime.parse(json['lastUpdated'] as String)
          : null,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sku': sku,
      'name': name,
      'categoryId': categoryId,
      'price': price,
      'stock': stock,
      'minStock': minStock,
      'warehouseId': warehouseId,
      'description': description,
      'lastUpdated': lastUpdated?.toIso8601String(),
      'imageUrl': imageUrl,
    };
  }

  Product copyWith({
    String? id,
    String? sku,
    String? name,
    String? categoryId,
    double? price,
    int? stock,
    int? minStock,
    String? warehouseId,
    String? description,
    DateTime? lastUpdated,
    String? imageUrl,
  }) {
    return Product(
      id: id ?? this.id,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      minStock: minStock ?? this.minStock,
      warehouseId: warehouseId ?? this.warehouseId,
      description: description ?? this.description,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  // Helper para determinar el nivel de stock
  StockLevel get stockLevel {
    if (stock == 0) return StockLevel.outOfStock;
    if (stock <= minStock) return StockLevel.low;
    return StockLevel.normal;
  }

  // Valor total del stock
  double get totalValue => stock * price;
}

enum StockLevel {
  normal, // Stock > minStock (verde)
  low, // Stock <= minStock pero > 0 (naranja)
  outOfStock, // Stock = 0 (rojo)
}
