import 'package:wejha/features/real_estate/add_real_estate/domain/entities/real_estate_params.dart';

class RealEstateModel extends RealEstateParams {
  const RealEstateModel({
    required super.publisher,
    required super.offerType,
    required super.mainAddress,
    required super.lat,
    required super.lan,
    required super.price,
    required super.paymentType,
    super.rentType,
    super.rateAllowedFor,
    required super.city,
    required super.space,
    required super.brushesStatus,
    required super.facade,
    required super.type,
    required super.numberOfRooms,
    required super.numberOfBathrooms,
    required super.floor,
    required super.description,
    required super.features,
    super.images,
  });

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'publisher': publisher,
      'offer_type': offerType,
      'main_address': mainAddress,
      'lat': lat,
      'lan': lan,
      'price': price,
      'payment_type': paymentType,
      'city': city,
      'space': space,
      'brushes_status': brushesStatus,
      'facade': facade,
      'type': type,
      'number_of_rooms': numberOfRooms,
      'number_of_bathrooms': numberOfBathrooms,
      'floor': floor,
      'description': description,
      'features': features,
    };

    if (rentType != null) {
      json['rent_type'] = rentType;
    }

    if (rateAllowedFor != null) {
      json['rate_allowed_for'] = rateAllowedFor;
    }

    return json;
  }
}

