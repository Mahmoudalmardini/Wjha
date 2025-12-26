import 'package:equatable/equatable.dart';

class CommunityListing extends Equatable {
  final int id;
  final String title;
  final String? description;
  final double? price;
  final String? priceType;
  final String? currency;
  final String? phoneNumber;
  final String? purpose;
  final int? subcategoryId;
  final double? lat;
  final double? lng;
  final String? city;
  final String? area;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<String> images;
  final Map<String, dynamic>? metadata;

  const CommunityListing({
    required this.id,
    required this.title,
    this.description,
    this.price,
    this.priceType,
    this.currency,
    this.phoneNumber,
    this.purpose,
    this.subcategoryId,
    this.lat,
    this.lng,
    this.city,
    this.area,
    required this.createdAt,
    required this.updatedAt,
    this.images = const [],
    this.metadata,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        price,
        priceType,
        currency,
        phoneNumber,
        purpose,
        subcategoryId,
        lat,
        lng,
        city,
        area,
        createdAt,
        updatedAt,
        images,
        metadata,
      ];
}

