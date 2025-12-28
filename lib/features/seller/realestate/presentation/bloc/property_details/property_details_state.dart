import 'package:equatable/equatable.dart';
import 'property_details_event.dart';

// --- States ---
class PropertyDetailsState extends Equatable {
  final DropdownOption? selectedCity;
  final String area;
  final DropdownOption? selectedFurnishing;
  final DropdownOption? selectedFacade;
  final DropdownOption? selectedPropertyType;
  final int roomCount;
  final int bathroomCount;
  final int floor;
  final List<String> selectedMainFeatures;
  final List<String> selectedOtherFeatures;
  final String description;
  final String paymentType; // 'cash' or 'installments'
  final bool isSubmitting;
  final bool isSuccess;

  // Dropdown Options - Syrian Governorates
  final List<DropdownOption> cityOptions = const [
    DropdownOption('1', 'دمشق'),
    DropdownOption('2', 'حلب'),
    DropdownOption('3', 'حمص'),
    DropdownOption('4', 'اللاذقية'),
    DropdownOption('5', 'طرطوس'),
    DropdownOption('6', 'حماة'),
    DropdownOption('7', 'إدلب'),
    DropdownOption('8', 'دير الزور'),
    DropdownOption('9', 'الحسكة'),
    DropdownOption('10', 'الرقة'),
    DropdownOption('11', 'السويداء'),
    DropdownOption('12', 'درعا'),
    DropdownOption('13', 'القنيطرة'),
    DropdownOption('14', 'دمشق ريف'),
  ];
  
  final List<DropdownOption> furnishingOptions = const [
    DropdownOption('1', 'مفروش'),
    DropdownOption('2', 'غير مفروش'),
  ];
  
  final List<DropdownOption> facadeOptions = const [
    DropdownOption('1', 'شمالية'),
    DropdownOption('2', 'جنوبية'),
    DropdownOption('3', 'شرقية'),
    DropdownOption('4', 'غربية'),
  ];
  
  final List<DropdownOption> propertyTypeOptions = const [
    DropdownOption('1', 'سكني'),
    DropdownOption('2', 'تجاري'),
  ];

  // Feature Lists
  final List<String> allMainFeatures = const [
    'تدفئة مركزية',
    'مسبح خاص',
    'سطح كامل',
    'سخان شمسي',
    'طاقة شمسية',
    'هاتف ارضي - بوابة',
  ];
  
  final List<String> allOtherFeatures = const [
    'مصعد',
    'حارس بوابة',
    'موقف للسيارات',
    'طاقة شمسية',
    'درج خارجي',
    'انترنت',
    'حديقة',
  ];

  const PropertyDetailsState({
    this.selectedCity,
    this.area = '',
    this.selectedFurnishing,
    this.selectedFacade,
    this.selectedPropertyType,
    this.roomCount = 1,
    this.bathroomCount = 1,
    this.floor = 1,
    this.selectedMainFeatures = const [],
    this.selectedOtherFeatures = const [],
    this.description = '',
    this.paymentType = 'cash',
    this.isSubmitting = false,
    this.isSuccess = false,
  });

  // Helper to check if form is valid
  bool get isValid =>
      selectedCity != null &&
      area.isNotEmpty &&
      selectedFurnishing != null &&
      selectedFacade != null &&
      selectedPropertyType != null;

  PropertyDetailsState copyWith({
    DropdownOption? selectedCity,
    String? area,
    DropdownOption? selectedFurnishing,
    DropdownOption? selectedFacade,
    DropdownOption? selectedPropertyType,
    int? roomCount,
    int? bathroomCount,
    int? floor,
    List<String>? selectedMainFeatures,
    List<String>? selectedOtherFeatures,
    String? description,
    String? paymentType,
    bool? isSubmitting,
    bool? isSuccess,
  }) {
    return PropertyDetailsState(
      selectedCity: selectedCity ?? this.selectedCity,
      area: area ?? this.area,
      selectedFurnishing: selectedFurnishing ?? this.selectedFurnishing,
      selectedFacade: selectedFacade ?? this.selectedFacade,
      selectedPropertyType: selectedPropertyType ?? this.selectedPropertyType,
      roomCount: roomCount ?? this.roomCount,
      bathroomCount: bathroomCount ?? this.bathroomCount,
      floor: floor ?? this.floor,
      selectedMainFeatures: selectedMainFeatures ?? this.selectedMainFeatures,
      selectedOtherFeatures: selectedOtherFeatures ?? this.selectedOtherFeatures,
      description: description ?? this.description,
      paymentType: paymentType ?? this.paymentType,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  List<Object?> get props => [
        selectedCity,
        area,
        selectedFurnishing,
        selectedFacade,
        selectedPropertyType,
        roomCount,
        bathroomCount,
        floor,
        selectedMainFeatures,
        selectedOtherFeatures,
        description,
        paymentType,
        isSubmitting,
        isSuccess,
      ];
}

