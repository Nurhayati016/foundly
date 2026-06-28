import 'dart:typed_data';
import 'dart:convert';

class LostItemModel {
  final String id;
  final String itemName;
  final String category;
  final String description;
  final String location;
  final String dateLost;
  final String imageUrl;
  final String ownerName;
  final String userEmail;
  final Uint8List? imageBytes;

  LostItemModel({
    required this.id,
    required this.itemName,
    required this.category,
    required this.description,
    required this.location,
    required this.dateLost,
    required this.imageUrl,
    required this.ownerName,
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
      'dateLost': dateLost,
      'imageUrl': imageUrl,
      'ownerName': ownerName,
      'userEmail': userEmail,

      'imageBytes': imageBytes != null ? base64Encode(imageBytes!) : null,
    };
  }

  factory LostItemModel.fromMap(Map<String, dynamic> map) {
    return LostItemModel(
      id: map['id'] ?? '',
      itemName: map['itemName'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      location: map['location'] ?? '',
      dateLost: map['dateLost'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      ownerName: map['ownerName'] ?? '',
      userEmail: map['userEmail'] ?? '',
      imageBytes: map['imageBytes'] != null
          ? base64Decode(map['imageBytes'])
          : null,
    );
  }

  LostItemModel copyWith({
    String? imageUrl,
    String? userEmail,
    Uint8List? imageBytes,
  }) {
    return LostItemModel(
      id: id,
      itemName: itemName,
      category: category,
      description: description,
      location: location,
      dateLost: dateLost,
      imageUrl: imageUrl ?? this.imageUrl,
      ownerName: ownerName,
      userEmail: userEmail ?? this.userEmail,
      imageBytes: imageBytes ?? this.imageBytes,
    );
  }
}
