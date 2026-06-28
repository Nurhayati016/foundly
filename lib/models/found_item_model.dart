import 'dart:typed_data';

class FoundItemModel {
  final String id;
  final String itemName;
  final String category;
  final String description;
  final String location;
  final String dateFound;
  final String imageUrl;
  final String finderName;
  final String userEmail;
  final Uint8List? imageBytes;

  FoundItemModel({
    required this.id,
    required this.itemName,
    required this.category,
    required this.description,
    required this.location,
    required this.dateFound,
    required this.imageUrl,
    required this.finderName,
    required this.userEmail,
    this.imageBytes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'itemName': itemName,
      'category': category,
      'description': description,
      'location': location,
      'dateFound': dateFound,
      'imageUrl': imageUrl,
      'finderName': finderName,
      'userEmail': userEmail,
    };
  }

  factory FoundItemModel.fromMap(Map<String, dynamic> map) {
    return FoundItemModel(
      id: map['id'] ?? '',
      itemName: map['itemName'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      location: map['location'] ?? '',
      dateFound: map['dateFound'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      finderName: map['finderName'] ?? '',
      userEmail: map['userEmail'] ?? '',
      imageBytes: null,
    );
  }

  FoundItemModel copyWith({
    String? imageUrl,
    String? userEmail,
    Uint8List? imageBytes,
  }) {
    return FoundItemModel(
      id: id,
      itemName: itemName,
      category: category,
      description: description,
      location: location,
      dateFound: dateFound,
      imageUrl: imageUrl ?? this.imageUrl,
      finderName: finderName,
      userEmail: userEmail ?? this.userEmail,
      imageBytes: imageBytes ?? this.imageBytes,
    );
  }
}
