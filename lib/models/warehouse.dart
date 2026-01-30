class Warehouse {
  final String id;
  final String name;
  final String location;
  final int capacity; // Max number of products
  final String address;
  final String? contactPerson;
  final String? phone;

  Warehouse({
    required this.id,
    required this.name,
    required this.location,
    required this.capacity,
    required this.address,
    this.contactPerson,
    this.phone,
  });

  factory Warehouse.fromJson(Map<String, dynamic> json) {
    return Warehouse(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      capacity: json['capacity'] as int,
      address: json['address'] as String,
      contactPerson: json['contactPerson'] as String?,
      phone: json['phone'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'capacity': capacity,
      'address': address,
      'contactPerson': contactPerson,
      'phone': phone,
    };
  }

  Warehouse copyWith({
    String? id,
    String? name,
    String? location,
    int? capacity,
    String? address,
    String? contactPerson,
    String? phone,
  }) {
    return Warehouse(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      capacity: capacity ?? this.capacity,
      address: address ?? this.address,
      contactPerson: contactPerson ?? this.contactPerson,
      phone: phone ?? this.phone,
    );
  }
}
