class Transaction {
  final int id;
  final String title;
  final List<String> documents;
  final List<String> steps;
  final String note;
  final List<String> price;
  final List<String> extra;

  Transaction({
    required this.id,
    required this.title,
    required this.documents,
    required this.steps,
    required this.note,
    required this.price,
    required this.extra,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      title: json['title'],
      documents: List<String>.from(json['documents']),
      steps: List<String>.from(json['steps']),
      note: json['note'] ?? "",
      price: List<String>.from(json['price']),
      extra: json['extra'] != null ? List<String>.from(json['extra']) : [],
    );
  }
}