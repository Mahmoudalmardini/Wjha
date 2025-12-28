import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:wejha/core/components/custom_text_field.dart';
import 'package:wejha/core/components/custom_buttons.dart';
import 'package:wejha/core/theme/app_colors.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/entities/real_estate_params.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/entities/real_estate_form_data.dart';
import 'package:wejha/features/real_estate/add_real_estate/presentation/bloc/add_real_estate_bloc.dart';
import 'package:wejha/features/real_estate/add_real_estate/presentation/bloc/add_real_estate_event.dart';
import 'package:wejha/features/real_estate/add_real_estate/presentation/bloc/add_real_estate_state.dart';
import 'package:wejha/features/community/listings/presentation/bloc/community_bloc.dart';
import 'package:wejha/features/community/listings/presentation/bloc/community_event.dart';

class AddRealEstatePage extends StatefulWidget {
  final RealEstateFormData? formData;
  
  const AddRealEstatePage({super.key, this.formData});

  @override
  State<AddRealEstatePage> createState() => _AddRealEstatePageState();
}

class _AddRealEstatePageState extends State<AddRealEstatePage> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  // Text controllers
  final _titleController = TextEditingController();
  final _serviceAddressController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _phoneController = TextEditingController();
  final _priceController = TextEditingController();
  final _areaController = TextEditingController();
  final _floorController = TextEditingController();

  // Dropdown values
  String? _selectedCity = 'دمشق';
  String? _selectedArea;
  String? _selectedFurnishing = 'مفروش';
  String? _selectedFacade = 'شمالية';
  String? _selectedPropertyType = 'سكني';
  String? _selectedPaymentType = 'كاش';
  String _countryCode = '+963';
  String _selectedCurrency = 'ل.س';

  // Range selections
  String? _selectedRoomsRange = '3-1';
  String? _selectedBathroomsRange = '3-1';
  bool _isCustomFloor = false;

  // Features - initialize from formData if available
  Map<String, bool> _mainFeatures = {
    'سخان شمسي': false,
    'طاقة شمسية': false,
    'مسبح خاص': false,
    'تدفئة مركزية': false,
    'سطح كامل': false,
    'هاتف ارضي - بوابة': false,
  };
  Map<String, bool> _otherFeatures = {
    'مصعد': false,
    'حارس بوابة': false,
    'موقف للسيارات': false,
    'درج خارجي': false,
    'انترنت': false,
    'حديقة': false,
  };

  // Images
  XFile? _mainImage;
  final List<XFile> _additionalImages = [];
  final ImagePicker _picker = ImagePicker();

  // Location
  double? _lat;
  double? _lan;

  @override
  void initState() {
    super.initState();
    
    // Initialize from formData if provided
    if (widget.formData != null) {
      final data = widget.formData!;
      
      // Set text fields
      _titleController.text = data.mainAddress;
      _serviceAddressController.text = data.serviceAddress ?? '';
      _descriptionController.text = data.description;
      _locationController.text = data.location;
      _phoneController.text = data.contactNumber ?? '';
      _priceController.text = data.price;
      _areaController.text = data.buildingArea ?? '';
      _floorController.text = data.floor.toString();
      
      // Set dropdowns
      _selectedCity = data.city ?? 'دمشق';
      _selectedArea = data.area;
      _selectedFurnishing = data.furnishing ?? 'مفروش';
      _selectedFacade = data.facade ?? 'شمالية';
      _selectedPropertyType = data.propertyType ?? 'سكني';
      _selectedPaymentType = data.paymentType == 'cash' ? 'كاش' : 'اقساط';
      _countryCode = data.countryCode ?? '+963';
      _selectedCurrency = data.selectedCurrency;
      
      // Set location
      _lat = data.lat;
      _lan = data.lan;
      
      // Set images from formData
      if (data.photos.isNotEmpty) {
        _mainImage = data.photos.first;
        if (data.photos.length > 1) {
          _additionalImages.addAll(data.photos.skip(1).take(3));
        }
      }
      
      // Set features - add all features from formData
      for (var feature in data.selectedMainFeatures) {
        _mainFeatures[feature] = true;
      }
      for (var feature in data.selectedOtherFeatures) {
        _otherFeatures[feature] = true;
      }
      
      // Set room/bathroom ranges based on counts
      _selectedRoomsRange = _getRangeFromCount(data.roomCount);
      _selectedBathroomsRange = _getRangeFromCount(data.bathroomCount);
    } else {
      _floorController.text = '1'; // Default if no formData
    }
  }
  
  String _getRangeFromCount(int count) {
    if (count >= 1 && count <= 3) return '3-1';
    if (count >= 4 && count <= 5) return '5-4';
    if (count >= 6 && count <= 7) return '7-6';
    return '10+';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _serviceAddressController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _phoneController.dispose();
    _priceController.dispose();
    _areaController.dispose();
    _floorController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _pickMainImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
      if (image != null) {
        setState(() {
          _mainImage = image;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('حدث خطأ أثناء تحميل الصورة: $e')),
      );
    }
  }

  Future<void> _pickAdditionalImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
      if (image != null && _additionalImages.length < 3) {
        setState(() {
          _additionalImages.add(image);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('حدث خطأ أثناء تحميل الصورة: $e')),
      );
    }
  }

  void _removeAdditionalImage(int index) {
    setState(() {
      _additionalImages.removeAt(index);
    });
  }

  void _selectLocation() {
    // TODO: Implement location picker
    // For now, set default coordinates
    setState(() {
      _lat = 33.5138;
      _lan = 36.2765;
      _locationController.text = 'انقر لتحديد الموقع';
    });
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Map features to IDs (hardcoded as per plan)
    // Create a map of feature names to IDs
    final Map<String, int> featureMap = {
      'سخان شمسي': 1,
      'طاقة شمسية': 2,
      'مسبح خاص': 3,
      'مصعد': 4,
      'حارس بوابة': 5,
      'تدفئة مركزية': 6,
      'سطح كامل': 7,
      'هاتف ارضي - بوابة': 8,
      'موقف للسيارات': 9,
      'درج خارجي': 10,
      'انترنت': 11,
      'حديقة': 12,
    };
    
    final List<int> featureIds = [];
    
    // Add features from _mainFeatures and _otherFeatures
    for (var entry in _mainFeatures.entries) {
      if (entry.value == true && featureMap.containsKey(entry.key)) {
        final id = featureMap[entry.key]!;
        if (!featureIds.contains(id)) featureIds.add(id);
      }
    }
    for (var entry in _otherFeatures.entries) {
      if (entry.value == true && featureMap.containsKey(entry.key)) {
        final id = featureMap[entry.key]!;
        if (!featureIds.contains(id)) featureIds.add(id);
      }
    }
    
    // Also include features from formData if available
    if (widget.formData != null) {
      for (var feature in widget.formData!.selectedMainFeatures) {
        if (featureMap.containsKey(feature)) {
          final id = featureMap[feature]!;
          if (!featureIds.contains(id)) featureIds.add(id);
        }
      }
      for (var feature in widget.formData!.selectedOtherFeatures) {
        if (featureMap.containsKey(feature)) {
          final id = featureMap[feature]!;
          if (!featureIds.contains(id)) featureIds.add(id);
        }
      }
    }

    // Use counts from formData if available, otherwise parse ranges
    int numberOfRooms;
    int numberOfBathrooms;
    
    if (widget.formData != null) {
      numberOfRooms = widget.formData!.roomCount;
      numberOfBathrooms = widget.formData!.bathroomCount;
    } else {
      // Parse room/bathroom ranges
      final roomsParts = _selectedRoomsRange?.split('-') ?? ['1'];
      final bathroomsParts = _selectedBathroomsRange?.split('-') ?? ['1'];
      final minRooms = int.tryParse(roomsParts[0]) ?? 1;
      final maxRooms = roomsParts.length > 1 ? (int.tryParse(roomsParts[1]) ?? minRooms) : minRooms;
      final minBathrooms = int.tryParse(bathroomsParts[0]) ?? 1;
      final maxBathrooms = bathroomsParts.length > 1 ? (int.tryParse(bathroomsParts[1]) ?? minBathrooms) : minBathrooms;
      
      // Use average for now (or first value)
      numberOfRooms = (minRooms + maxRooms) ~/ 2;
      numberOfBathrooms = (minBathrooms + maxBathrooms) ~/ 2;
    }

    // Map Arabic values to English
    final paymentTypeMap = {'كاش': 'cash', 'اقساط': 'installments'};
    final furnishingMap = {'مفروش': 'fully_furnished', 'غير مفروش': 'unfurnished', 'نصف مفروش': 'semi_furnished'};
    final facadeMap = {'شمالية': 'north', 'جنوبية': 'south', 'شرقية': 'east', 'غربية': 'west'};
    final typeMap = {'سكني': 'residential', 'تجاري': 'commercial', 'فيلا': 'villa', 'شقة': 'apartment'};

    // Use formData values as defaults, allow override from review page
    final params = RealEstateParams(
      publisher: 'owner',
      offerType: 'sale',
      mainAddress: _titleController.text.isNotEmpty 
          ? _titleController.text 
          : (widget.formData?.mainAddress ?? ''),
      lat: _lat ?? widget.formData?.lat ?? 33.5138,
      lan: _lan ?? widget.formData?.lan ?? 36.2765,
      price: double.tryParse(_priceController.text) != null && _priceController.text.isNotEmpty
          ? double.parse(_priceController.text)
          : (double.tryParse(widget.formData?.price ?? '0') ?? 0.0),
      paymentType: paymentTypeMap[_selectedPaymentType] ?? widget.formData?.paymentType ?? 'cash',
      city: _selectedCity ?? widget.formData?.city ?? 'دمشق',
      space: double.tryParse(_areaController.text) != null && _areaController.text.isNotEmpty
          ? double.parse(_areaController.text)
          : (double.tryParse(widget.formData?.buildingArea ?? '0') ?? 0.0),
      brushesStatus: furnishingMap[_selectedFurnishing] ?? 
          (widget.formData?.furnishing == 'مفروش' ? 'fully_furnished' : 'unfurnished'),
      facade: facadeMap[_selectedFacade] ?? 
          (widget.formData?.facade == 'شمالية' ? 'north' : 'south'),
      type: typeMap[_selectedPropertyType] ?? 
          (widget.formData?.propertyType == 'سكني' ? 'residential' : 'commercial'),
      numberOfRooms: numberOfRooms,
      numberOfBathrooms: numberOfBathrooms,
      floor: int.tryParse(_floorController.text) != null && _floorController.text.isNotEmpty
          ? int.parse(_floorController.text)
          : (widget.formData?.floor ?? 1),
      description: _descriptionController.text.isNotEmpty 
          ? _descriptionController.text 
          : (widget.formData?.description ?? ''),
      features: featureIds,
      images: [
        // Use images from formData if available, otherwise use picked images
        if (widget.formData != null && widget.formData!.photos.isNotEmpty)
          ...widget.formData!.photos.map((img) => img.path)
        else ...[
          if (_mainImage != null) _mainImage!.path,
          ..._additionalImages.map((img) => img.path),
        ],
      ],
    );

    context.read<AddRealEstateBloc>().add(SubmitRealEstateEvent(params: params));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddRealEstateBloc, AddRealEstateState>(
      listener: (context, state) {
        if (state is AddRealEstateSuccess) {
          // Refresh community listings
          context.read<CommunityBloc>().add(const LoadRecentListings());
          context.read<CommunityBloc>().add(const LoadPopularListings());
          
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم نشر الإعلان بنجاح'),
              backgroundColor: AppColors.success,
            ),
          );
          Navigator.pop(context);
        } else if (state is AddRealEstateError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'مراجعة سريعة لاعلانك',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              fontFamily: 'LamaSans',
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.arrow_forward, color: AppColors.textPrimary),
              onPressed: () {},
            ),
          ],
        ),
        body: Directionality(
          textDirection: TextDirection.rtl,
          child: Form(
            key: _formKey,
            child: BlocBuilder<AddRealEstateBloc, AddRealEstateState>(
              builder: (context, state) {
                final isLoading = state is AddRealEstateLoading;
                return SingleChildScrollView(
                  controller: _scrollController,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16.h),
                      // Property Type Selection
                      _buildPropertyTypeButton(),
                      SizedBox(height: 24.h),
                      // Images Section (show images from previous page)
                      _buildImagesSection(),
                      SizedBox(height: 24.h),
                      // Main Title
                      _buildLabel('العنوان الرئيسي'),
                      SizedBox(height: 8.h),
                      CustomTextField(
                        controller: _titleController,
                        hintText: 'أدخل العنوان الرئيسي',
                        validator: (value) => value?.isEmpty ?? true ? 'هذا الحقل مطلوب' : null,
                      ),
                      SizedBox(height: 16.h),
                      // Service Address
                      _buildLabel('عنوان الخدمة'),
                      SizedBox(height: 8.h),
                      CustomTextField(
                        controller: _serviceAddressController,
                        hintText: 'أدخل عنوان الخدمة',
                      ),
                      SizedBox(height: 16.h),
                      // Description
                      _buildLabel('الوصف'),
                      SizedBox(height: 8.h),
                      CustomTextField(
                        controller: _descriptionController,
                        hintText: 'اكتب هنا',
                        keyboardType: TextInputType.multiline,
                        height: 100.h,
                        contentPadding: EdgeInsets.all(16.w),
                      ),
                      SizedBox(height: 16.h),
                      // Location
                      _buildLabel('الموقع'),
                      SizedBox(height: 8.h),
                      CustomTextField(
                        controller: _locationController,
                        hintText: 'انقر لتحديد الموقع',
                        prefixIcon: const Icon(Icons.location_on, color: AppColors.primary),
                        readOnly: true,
                        onTap: _selectLocation,
                      ),
                      SizedBox(height: 16.h),
                      // Contact Number
                      _buildLabel('رقم التواصل'),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          SizedBox(
                            width: 120.w,
                            child: CountryCodePicker(
                              onChanged: (code) {
                                setState(() {
                                  _countryCode = code.dialCode ?? '+963';
                                });
                              },
                              initialSelection: 'SY',
                              favorite: ['+963', 'SY'],
                              showCountryOnly: false,
                              showOnlyCountryWhenClosed: false,
                              alignLeft: false,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: CustomTextField(
                              controller: _phoneController,
                              hintText: '988 695 527',
                              keyboardType: TextInputType.phone,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      // Price
                      _buildLabel('السعر'),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Container(
                            width: 80.w,
                            padding: EdgeInsets.symmetric(horizontal: 12.w),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: DropdownButton<String>(
                              value: _selectedCurrency,
                              isExpanded: true,
                              underline: const SizedBox(),
                              items: const [
                                DropdownMenuItem(value: 'ل.س', child: Text('ل.س')),
                                DropdownMenuItem(value: '\$', child: Text('\$')),
                              ],
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() {
                                    _selectedCurrency = value;
                                  });
                                }
                              },
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: CustomTextField(
                              controller: _priceController,
                              hintText: '0.00',
                              keyboardType: TextInputType.number,
                              validator: (value) => value?.isEmpty ?? true ? 'هذا الحقل مطلوب' : null,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      // Payment Type checkboxes
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Checkbox(
                                  value: _selectedPaymentType == 'كاش',
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedPaymentType = value == true ? 'كاش' : 'اقساط';
                                    });
                                  },
                                  activeColor: AppColors.primary,
                                ),
                                Text('كاش', style: TextStyle(fontSize: 14.sp)),
                              ],
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Checkbox(
                                  value: _selectedPaymentType == 'اقساط',
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedPaymentType = value == true ? 'اقساط' : 'كاش';
                                    });
                                  },
                                  activeColor: AppColors.primary,
                                ),
                                Text('اقساط', style: TextStyle(fontSize: 14.sp)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      // City
                      _buildLabel('المدينة'),
                      SizedBox(height: 8.h),
                      _buildDropdown(
                        value: _selectedCity,
                        items: const [
                          'دمشق',
                          'حلب',
                          'حمص',
                          'اللاذقية',
                          'طرطوس',
                          'حماة',
                          'إدلب',
                          'دير الزور',
                          'الحسكة',
                          'الرقة',
                          'السويداء',
                          'درعا',
                          'القنيطرة',
                          'دمشق ريف',
                        ],
                        onChanged: (value) => setState(() => _selectedCity = value),
                      ),
                      SizedBox(height: 16.h),
                      // Building Area
                      _buildLabel('مساحة البناء'),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              controller: _areaController,
                              hintText: '0.00',
                              keyboardType: TextInputType.number,
                              validator: (value) => value?.isEmpty ?? true ? 'هذا الحقل مطلوب' : null,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Text(
                              'متر مربع',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      // Furnishing
                      _buildLabel('الفرش'),
                      SizedBox(height: 8.h),
                      _buildDropdown(
                        value: _selectedFurnishing,
                        items: ['مفروش', 'غير مفروش', 'نصف مفروش'],
                        onChanged: (value) => setState(() => _selectedFurnishing = value),
                      ),
                      SizedBox(height: 16.h),
                      // Facade
                      _buildLabel('الواجهة'),
                      SizedBox(height: 8.h),
                      _buildDropdown(
                        value: _selectedFacade,
                        items: ['شمالية', 'جنوبية', 'شرقية', 'غربية'],
                        onChanged: (value) => setState(() => _selectedFacade = value),
                      ),
                      SizedBox(height: 16.h),
                      // Property Type
                      _buildLabel('نوع العقار'),
                      SizedBox(height: 8.h),
                      _buildDropdown(
                        value: _selectedPropertyType,
                        items: ['سكني', 'تجاري', 'فيلا', 'شقة'],
                        onChanged: (value) => setState(() => _selectedPropertyType = value),
                      ),
                      SizedBox(height: 24.h),
                      // Number of Rooms
                      _buildRangeSection(
                        'عدد الغرف',
                        _selectedRoomsRange,
                        ['3-1', '5-4', '7-6', '10+'],
                        (value) => setState(() => _selectedRoomsRange = value),
                      ),
                      SizedBox(height: 16.h),
                      // Number of Bathrooms
                      _buildRangeSection(
                        'عدد الحمامات',
                        _selectedBathroomsRange,
                        ['3-1', '5-4', '7-6', '10+'],
                        (value) => setState(() => _selectedBathroomsRange = value),
                      ),
                      SizedBox(height: 16.h),
                      // Floor
                      _buildFloorSection(),
                      SizedBox(height: 24.h),
                      // Main Features
                      _buildLabel('المزايا الرئيسية'),
                      SizedBox(height: 12.h),
                      _buildFeatureChips(_mainFeatures, true),
                      SizedBox(height: 24.h),
                      // Other Features
                      _buildLabel('مزايا اخرى'),
                      SizedBox(height: 12.h),
                      _buildFeatureChips(_otherFeatures, false),
                      SizedBox(height: 32.h),
                      // Submit Button
                      CustomElevatedButton(
                        text: 'نشر',
                        onPressed: isLoading ? null : _submitForm,
                        isLoading: isLoading,
                        backgroundColor: AppColors.primary,
                      ),
                      SizedBox(height: 32.h),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        fontFamily: 'LamaSans',
      ),
    );
  }

  Widget _buildPropertyTypeButton() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications, color: AppColors.primary),
          SizedBox(width: 8.w),
          Text(
            'عقار للبيع',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
              fontFamily: 'LamaSans',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('صور العقار'),
        SizedBox(height: 12.h),
        // Main image
        GestureDetector(
          onTap: _pickMainImage,
          child: Container(
            width: double.infinity,
            height: 200.h,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.border),
            ),
            child: _mainImage != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.file(
                      File(_mainImage!.path),
                      fit: BoxFit.cover,
                    ),
                  )
                : Icon(Icons.add_photo_alternate, size: 48.sp, color: AppColors.textSecondary),
          ),
        ),
        SizedBox(height: 12.h),
        // Additional images
        Row(
          children: [
            ...List.generate(3, (index) {
              if (index < _additionalImages.length) {
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: index > 0 ? 8.w : 0),
                    child: Stack(
                      children: [
                        Container(
                          height: 80.h,
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: Image.file(
                              File(_additionalImages[index].path),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 4.h,
                          left: 4.w,
                          child: GestureDetector(
                            onTap: () => _removeAdditionalImage(index),
                            child: Container(
                              padding: EdgeInsets.all(4.w),
                              decoration: const BoxDecoration(
                                color: AppColors.error,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.close, size: 16.sp, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } else {
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: index > 0 ? 8.w : 0),
                    child: GestureDetector(
                      onTap: _pickAdditionalImage,
                      child: Container(
                        height: 80.h,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Icon(Icons.camera_alt, color: AppColors.primary, size: 24.sp),
                      ),
                    ),
                  ),
                );
              }
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item, style: TextStyle(fontSize: 14.sp)),
          );
        }).toList(),
        onChanged: onChanged,
        icon: Icon(Icons.arrow_drop_down, color: AppColors.primary),
      ),
    );
  }

  Widget _buildRangeSection(
    String title,
    String? selectedValue,
    List<String> options,
    Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _buildLabel(title),
            const Spacer(),
            Icon(Icons.keyboard_arrow_up, color: AppColors.textSecondary),
          ],
        ),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: options.map((option) {
            final isSelected = selectedValue == option;
            return GestureDetector(
              onTap: () => onChanged(option),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : AppColors.surface,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isSelected)
                      Icon(Icons.check, color: AppColors.primary, size: 16.sp),
                    if (isSelected) SizedBox(width: 4.w),
                    Text(
                      option,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: isSelected ? AppColors.primary : AppColors.textPrimary,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildFloorSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _buildLabel('الطابق'),
            const Spacer(),
            Icon(Icons.keyboard_arrow_up, color: AppColors.textSecondary),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Container(
              width: 100.w,
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.remove, size: 18.sp),
                    onPressed: () {
                      final current = int.tryParse(_floorController.text) ?? 1;
                      if (current > 1) {
                        setState(() {
                          _floorController.text = (current - 1).toString();
                        });
                      }
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  Flexible(
                    child: TextField(
                      controller: _floorController,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      style: TextStyle(fontSize: 14.sp),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 4),
                        isDense: true,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.add, size: 18.sp),
                    onPressed: () {
                      final current = int.tryParse(_floorController.text) ?? 1;
                      setState(() {
                        _floorController.text = (current + 1).toString();
                      });
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Flexible(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isCustomFloor = !_isCustomFloor;
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  decoration: BoxDecoration(
                    color: _isCustomFloor ? Colors.white : AppColors.surface,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: _isCustomFloor ? AppColors.primary : AppColors.border,
                      width: _isCustomFloor ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_isCustomFloor)
                        Icon(Icons.check, color: AppColors.primary, size: 16.sp),
                      if (_isCustomFloor) SizedBox(width: 4.w),
                      Flexible(
                        child: Text(
                          'مخصص',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: _isCustomFloor ? AppColors.primary : AppColors.textPrimary,
                            fontWeight: _isCustomFloor ? FontWeight.w600 : FontWeight.normal,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeatureChips(Map<String, bool> features, bool isMain) {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: features.entries.map((entry) {
        final isSelected = entry.value;
        return GestureDetector(
          onTap: () {
            setState(() {
              features[entry.key] = !isSelected;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : AppColors.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isSelected)
                  Icon(Icons.check, color: AppColors.primary, size: 16.sp),
                if (isSelected) SizedBox(width: 4.w),
                Text(
                  entry.key,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: isSelected ? AppColors.primary : AppColors.textPrimary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

