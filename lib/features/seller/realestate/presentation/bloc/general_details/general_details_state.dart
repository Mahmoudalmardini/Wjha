import 'package:equatable/equatable.dart';

// --- States ---
class GeneralDetailsState extends Equatable {
  final String mainAddress;
  final String location;
  final String price;
  final String selectedCurrency;
  final String paymentType; // 'cash' or 'installments'
  final bool isSubmitting;
  final bool isSuccess;

  // Currency options - Syrian pound and US dollar only
  final List<String> currencyOptions = const ['ل.س', '\$'];
  
  // Payment type options
  static const String paymentTypeCash = 'cash';
  static const String paymentTypeInstallments = 'installments';

  const GeneralDetailsState({
    this.mainAddress = '',
    this.location = '',
    this.price = '',
    this.selectedCurrency = 'ل.س',
    this.paymentType = 'cash',
    this.isSubmitting = false,
    this.isSuccess = false,
  });

  // Helper to check if form is valid
  bool get isValid => 
      mainAddress.isNotEmpty && 
      location.isNotEmpty && 
      price.isNotEmpty;

  GeneralDetailsState copyWith({
    String? mainAddress,
    String? location,
    String? price,
    String? selectedCurrency,
    String? paymentType,
    bool? isSubmitting,
    bool? isSuccess,
  }) {
    return GeneralDetailsState(
      mainAddress: mainAddress ?? this.mainAddress,
      location: location ?? this.location,
      price: price ?? this.price,
      selectedCurrency: selectedCurrency ?? this.selectedCurrency,
      paymentType: paymentType ?? this.paymentType,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  List<Object?> get props => [
        mainAddress,
        location,
        price,
        selectedCurrency,
        paymentType,
        isSubmitting,
        isSuccess,
      ];
}

