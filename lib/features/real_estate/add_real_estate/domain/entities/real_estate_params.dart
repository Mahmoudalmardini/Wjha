import 'package:equatable/equatable.dart';

class RealEstateParams extends Equatable {
  final String publisher;
  final String offerType; // "sale" or "rent"
  final String mainAddress;
  final double lat;
  final double lan;
  final double price;
  final String paymentType; // "cash" or "installment"
  final String? rentType; // For rent only
  final String? rateAllowedFor; // "families", "investors", etc.
  final String city;
  final double space;
  final String brushesStatus; // "new", "good", "fully_furnished", etc.
  final String facade; // "north", "south", "east", "west"
  final String type; // "residential", "commercial", "villa", "apartment"
  final int numberOfRooms;
  final int numberOfBathrooms;
  final int floor;
  final String description;
  final List<int> features; // Feature IDs
  final List<String>? images; // Image file paths

  const RealEstateParams({
    required this.publisher,
    required this.offerType,
    required this.mainAddress,
    required this.lat,
    required this.lan,
    required this.price,
    required this.paymentType,
    this.rentType,
    this.rateAllowedFor,
    required this.city,
    required this.space,
    required this.brushesStatus,
    required this.facade,
    required this.type,
    required this.numberOfRooms,
    required this.numberOfBathrooms,
    required this.floor,
    required this.description,
    required this.features,
    this.images,
  });

  @override
  List<Object?> get props => [
        publisher,
        offerType,
        mainAddress,
        lat,
        lan,
        price,
        paymentType,
        rentType,
        rateAllowedFor,
        city,
        space,
        brushesStatus,
        facade,
        type,
        numberOfRooms,
        numberOfBathrooms,
        floor,
        description,
        features,
        images,
      ];
}

