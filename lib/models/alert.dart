class Alert {
  final String id;
  final AlertType type;
  final String productId;
  final AlertLevel level;
  final DateTime date;
  final String message;
  final bool resolved;
  final String? actionSuggestion;

  Alert({
    required this.id,
    required this.type,
    required this.productId,
    required this.level,
    required this.date,
    required this.message,
    this.resolved = false,
    this.actionSuggestion,
  });

  factory Alert.fromJson(Map<String, dynamic> json) {
    return Alert(
      id: json['id'] as String,
      type: AlertType.values.byName(json['type'] as String),
      productId: json['productId'] as String,
      level: AlertLevel.values.byName(json['level'] as String),
      date: DateTime.parse(json['date'] as String),
      message: json['message'] as String,
      resolved: json['resolved'] as bool? ?? false,
      actionSuggestion: json['actionSuggestion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'productId': productId,
      'level': level.name,
      'date': date.toIso8601String(),
      'message': message,
      'resolved': resolved,
      'actionSuggestion': actionSuggestion,
    };
  }

  Alert copyWith({
    String? id,
    AlertType? type,
    String? productId,
    AlertLevel? level,
    DateTime? date,
    String? message,
    bool? resolved,
    String? actionSuggestion,
  }) {
    return Alert(
      id: id ?? this.id,
      type: type ?? this.type,
      productId: productId ?? this.productId,
      level: level ?? this.level,
      date: date ?? this.date,
      message: message ?? this.message,
      resolved: resolved ?? this.resolved,
      actionSuggestion: actionSuggestion ?? this.actionSuggestion,
    );
  }
}

enum AlertType {
  outOfStock, // Sin stock
  lowStock, // Stock bajo
  expiringSoon, // Próximo a vencer
  discrepancy, // Discrepancia en inventario
  noMovement, // Sin movimiento por mucho tiempo
}

enum AlertLevel {
  critical, // 🔴 Crítico (sin stock, vencido)
  warning, // 🟠 Advertencia (stock bajo, próximo a vencer)
  info, // 🔵 Información (sin movimiento)
}

extension AlertTypeExtension on AlertType {
  String get displayName {
    switch (this) {
      case AlertType.outOfStock:
        return 'Sin Stock';
      case AlertType.lowStock:
        return 'Stock Bajo';
      case AlertType.expiringSoon:
        return 'Próximo a Vencer';
      case AlertType.discrepancy:
        return 'Discrepancia';
      case AlertType.noMovement:
        return 'Sin Movimiento';
    }
  }

  String get icon {
    switch (this) {
      case AlertType.outOfStock:
        return '🔴';
      case AlertType.lowStock:
        return '🟠';
      case AlertType.expiringSoon:
        return '📅';
      case AlertType.discrepancy:
        return '🔍';
      case AlertType.noMovement:
        return '📉';
    }
  }
}

extension AlertLevelExtension on AlertLevel {
  String get icon {
    switch (this) {
      case AlertLevel.critical:
        return '🔴';
      case AlertLevel.warning:
        return '🟠';
      case AlertLevel.info:
        return '🔵';
    }
  }
}
