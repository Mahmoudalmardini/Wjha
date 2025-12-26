import '../../domain/entities/community_listing.dart';

class CommunityListingModel extends CommunityListing {
  const CommunityListingModel({
    required super.id,
    required super.title,
    super.description,
    super.price,
    super.priceType,
    super.currency,
    super.phoneNumber,
    super.purpose,
    super.subcategoryId,
    super.lat,
    super.lng,
    super.city,
    super.area,
    required super.createdAt,
    required super.updatedAt,
    super.images,
    super.metadata,
  });

  factory CommunityListingModel.fromJson(Map<String, dynamic> json) {
    // Parse images - handle both List and String formats
    List<String> parseImages(dynamic images) {
      if (images == null) return [];
      if (images is List) {
        return images.map((e) => e.toString()).toList();
      }
      if (images is String && images.isNotEmpty) {
        return [images];
      }
      return [];
    }

    // Parse datetime with fallback
    DateTime parseDateTime(dynamic value) {
      if (value == null) return DateTime.now();
      try {
        return DateTime.parse(value.toString());
      } catch (e) {
        return DateTime.now();
      }
    }

    // Parse double safely
    double? parseDouble(dynamic value) {
      if (value == null) return null;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      return double.tryParse(value.toString());
    }

    // Parse int safely
    int? parseInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      return int.tryParse(value.toString());
    }

    // Map real estate fields to community listing fields
    // Backend returns: main_address, lat, lan (not lng), publisher, etc.
    final title = json['title']?.toString() ?? 
                  json['main_address']?.toString() ?? 
                  json['publisher']?.toString() ?? 
                  '';
    
    // Handle location - backend uses 'lan' instead of 'lng'
    final latitude = parseDouble(json['lat'] ?? json['latitude']);
    final longitude = parseDouble(json['lng'] ?? json['longitude'] ?? json['lan']);
    
    // Handle area/space
    final areaValue = json['area']?.toString() ?? json['space']?.toString();
    
    // Build metadata from real estate specific fields
    Map<String, dynamic>? metadata = {};
    if (json['type'] != null) metadata?['type'] = json['type'];
    if (json['offer_type'] != null) metadata?['offer_type'] = json['offer_type'];
    if (json['payment_type'] != null) metadata?['payment_type'] = json['payment_type'];
    if (json['number_of_rooms'] != null) metadata?['number_of_rooms'] = json['number_of_rooms'];
    if (json['number_of_bathrooms'] != null) metadata?['number_of_bathrooms'] = json['number_of_bathrooms'];
    if (json['floor'] != null) metadata?['floor'] = json['floor'];
    if (json['publisher'] != null) metadata?['publisher'] = json['publisher'];
    if (json['features'] != null) metadata?['features'] = json['features'];
    if (json['owner'] != null) metadata?['owner'] = json['owner'];
    if (metadata?.isEmpty ?? true) metadata = null;

    return CommunityListingModel(
      id: parseInt(json['id']) ?? 0,
      title: title,
      description: json['description']?.toString(),
      price: parseDouble(json['price']),
      priceType: json['price_type']?.toString() ?? json['payment_type']?.toString(),
      currency: json['currency']?.toString(),
      phoneNumber: json['phone_number']?.toString() ?? 
                   json['phone']?.toString() ?? 
                   (json['owner'] is Map ? json['owner']['phone']?.toString() : null),
      purpose: json['purpose']?.toString() ?? json['offer_type']?.toString(),
      subcategoryId: parseInt(json['subcategory_id']),
      lat: latitude,
      lng: longitude,
      city: json['city']?.toString(),
      area: areaValue,
      createdAt: parseDateTime(json['created_at']),
      updatedAt: parseDateTime(json['updated_at']),
      images: parseImages(json['images'] ?? json['primary_image'] ?? json['image'] ?? json['photos']),
      metadata: metadata,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      if (description != null) 'description': description,
      if (price != null) 'price': price,
      if (priceType != null) 'price_type': priceType,
      if (currency != null) 'currency': currency,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (purpose != null) 'purpose': purpose,
      if (subcategoryId != null) 'subcategory_id': subcategoryId,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (city != null) 'city': city,
      if (area != null) 'area': area,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'images': images,
      if (metadata != null) 'metadata': metadata,
    };
  }

  CommunityListing toEntity() {
    // Since CommunityListingModel extends CommunityListing, we can return this
    return this;
  }
}

