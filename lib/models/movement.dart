class Movement {
  final String id;
  final DateTime date;
  final MovementType type;
  final String productId;
  final int quantity; // Positivo para entrada, negativo para salida
  final String? warehouseOriginId;
  final String? warehouseDestinationId;
  final String user; // Nombre del usuario que registró
  final String? reference; // OC-XXX, VTA-XXX, TRANS-XXX, etc.
  final String? notes;

  Movement({
    required this.id,
    required this.date,
    required this.type,
    required this.productId,
    required this.quantity,
    this.warehouseOriginId,
    this.warehouseDestinationId,
    required this.user,
    this.reference,
    this.notes,
  });

  factory Movement.fromJson(Map<String, dynamic> json) {
    return Movement(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      type: MovementType.values.byName(json['type'] as String),
      productId: json['productId'] as String,
      quantity: json['quantity'] as int,
      warehouseOriginId: json['warehouseOriginId'] as String?,
      warehouseDestinationId: json['warehouseDestinationId'] as String?,
      user: json['user'] as String,
      reference: json['reference'] as String?,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'type': type.name,
      'productId': productId,
      'quantity': quantity,
      'warehouseOriginId': warehouseOriginId,
      'warehouseDestinationId': warehouseDestinationId,
      'user': user,
      'reference': reference,
      'notes': notes,
    };
  }

  Movement copyWith({
    String? id,
    DateTime? date,
    MovementType? type,
    String? productId,
    int? quantity,
    String? warehouseOriginId,
    String? warehouseDestinationId,
    String? user,
    String? reference,
    String? notes,
  }) {
    return Movement(
      id: id ?? this.id,
      date: date ?? this.date,
      type: type ?? this.type,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      warehouseOriginId: warehouseOriginId ?? this.warehouseOriginId,
      warehouseDestinationId:
          warehouseDestinationId ?? this.warehouseDestinationId,
      user: user ?? this.user,
      reference: reference ?? this.reference,
      notes: notes ?? this.notes,
    );
  }
}

enum MovementType {
  entry, // Entrada (compras, devoluciones de clientes)
  exit, // Salida (ventas, consumo)
  transfer, // Transferencia entre almacenes
  adjustment, // Ajuste de inventario
  return_, // Devolución a proveedor
  shrinkage, // Merma (daño, vencimiento, pérdida)
}

extension MovementTypeExtension on MovementType {
  String get displayName {
    switch (this) {
      case MovementType.entry:
        return 'Entrada';
      case MovementType.exit:
        return 'Salida';
      case MovementType.transfer:
        return 'Transferencia';
      case MovementType.adjustment:
        return 'Ajuste';
      case MovementType.return_:
        return 'Devolución';
      case MovementType.shrinkage:
        return 'Merma';
    }
  }

  String get icon {
    switch (this) {
      case MovementType.entry:
        return '🟢';
      case MovementType.exit:
        return '🔴';
      case MovementType.transfer:
        return '🔵';
      case MovementType.adjustment:
        return '🟡';
      case MovementType.return_:
        return '🟠';
      case MovementType.shrinkage:
        return '🟣';
    }
  }
}
