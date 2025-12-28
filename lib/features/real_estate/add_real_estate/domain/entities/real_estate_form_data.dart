import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

/// Data model to hold all form data from all pages in the real estate posting flow
class RealEstateFormData extends Equatable {
  // From AddPhotosPage
  final List<XFile> photos;

  // From GeneralDetailsPage
  final String mainAddress;
  final String location;
  final String price;
  final String selectedCurrency;
  final String paymentType; // 'cash' or 'installments'
  final double? lat;
  final double? lan;

  // From PropertyDetailsPage
  final String? city;
  final String? area;
  final String? buildingArea;
  final String? furnishing;
  final String? facade;
  final String? propertyType;
  final int roomCount;
  final int bathroomCount;
  final int floor;
  final List<String> selectedMainFeatures;
  final List<String> selectedOtherFeatures;
  final String description;

  // Additional fields for final review
  final String? serviceAddress;
  final String? contactNumber;
  final String? countryCode;

  const RealEstateFormData({
    this.photos = const [],
    this.mainAddress = '',
    this.location = '',
    this.price = '',
    this.selectedCurrency = 'ل.س',
    this.paymentType = 'cash',
    this.lat,
    this.lan,
    this.city,
    this.area,
    this.buildingArea = '',
    this.furnishing,
    this.facade,
    this.propertyType,
    this.roomCount = 1,
    this.bathroomCount = 1,
    this.floor = 1,
    this.selectedMainFeatures = const [],
    this.selectedOtherFeatures = const [],
    this.description = '',
    this.serviceAddress,
    this.contactNumber,
    this.countryCode,
  });

  RealEstateFormData copyWith({
    List<XFile>? photos,
    String? mainAddress,
    String? location,
    String? price,
    String? selectedCurrency,
    String? paymentType,
    double? lat,
    double? lan,
    String? city,
    String? area,
    String? buildingArea,
    String? furnishing,
    String? facade,
    String? propertyType,
    int? roomCount,
    int? bathroomCount,
    int? floor,
    List<String>? selectedMainFeatures,
    List<String>? selectedOtherFeatures,
    String? description,
    String? serviceAddress,
    String? contactNumber,
    String? countryCode,
  }) {
    return RealEstateFormData(
      photos: photos ?? this.photos,
      mainAddress: mainAddress ?? this.mainAddress,
      location: location ?? this.location,
      price: price ?? this.price,
      selectedCurrency: selectedCurrency ?? this.selectedCurrency,
      paymentType: paymentType ?? this.paymentType,
      lat: lat ?? this.lat,
      lan: lan ?? this.lan,
      city: city ?? this.city,
      area: area ?? this.area,
      buildingArea: buildingArea ?? this.buildingArea,
      furnishing: furnishing ?? this.furnishing,
      facade: facade ?? this.facade,
      propertyType: propertyType ?? this.propertyType,
      roomCount: roomCount ?? this.roomCount,
      bathroomCount: bathroomCount ?? this.bathroomCount,
      floor: floor ?? this.floor,
      selectedMainFeatures: selectedMainFeatures ?? this.selectedMainFeatures,
      selectedOtherFeatures: selectedOtherFeatures ?? this.selectedOtherFeatures,
      description: description ?? this.description,
      serviceAddress: serviceAddress ?? this.serviceAddress,
      contactNumber: contactNumber ?? this.contactNumber,
      countryCode: countryCode ?? this.countryCode,
    );
  }

  @override
  List<Object?> get props => [
        photos,
        mainAddress,
        location,
        price,
        selectedCurrency,
        paymentType,
        lat,
        lan,
        city,
        area,
        buildingArea,
        furnishing,
        facade,
        propertyType,
        roomCount,
        bathroomCount,
        floor,
        selectedMainFeatures,
        selectedOtherFeatures,
        description,
        serviceAddress,
        contactNumber,
        countryCode,
      ];
}



