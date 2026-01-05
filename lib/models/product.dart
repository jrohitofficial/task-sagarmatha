class Product {
  final String id;
  String name;
  String department;
  String subcategory;
  String supplier;
  int currentStock;
  int minLevel;
  double rate;
  String unit;
  String status;
  DateTime lastRestocked;
  String? imagePath;
  bool requiresIndividualTracking;

  Product({
    required this.id,
    required this.name,
    required this.department,
    required this.subcategory,
    required this.supplier,
    required this.currentStock,
    required this.minLevel,
    required this.rate,
    required this.unit,
    required this.status,
    required this.lastRestocked,
    this.imagePath,
    this.requiresIndividualTracking = false,
  });

  bool get isLowStock => currentStock < minLevel;

  Product copyWith({
    String? name,
    String? department,
    String? subcategory,
    String? supplier,
    int? currentStock,
    int? minLevel,
    double? rate,
    String? unit,
    String? status,
    DateTime? lastRestocked,
    String? imagePath,
    bool? requiresIndividualTracking,
  }) {
    return Product(
      id: id,
      name: name ?? this.name,
      department: department ?? this.department,
      subcategory: subcategory ?? this.subcategory,
      supplier: supplier ?? this.supplier,
      currentStock: currentStock ?? this.currentStock,
      minLevel: minLevel ?? this.minLevel,
      rate: rate ?? this.rate,
      unit: unit ?? this.unit,
      status: status ?? this.status,
      lastRestocked: lastRestocked ?? this.lastRestocked,
      imagePath: imagePath ?? this.imagePath,
      requiresIndividualTracking: requiresIndividualTracking ?? this.requiresIndividualTracking,
    );
  }
}
