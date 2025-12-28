import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wejha/core/theme/app_colors.dart';
import '../bloc/property_details/property_details_bloc.dart';
import '../bloc/property_details/property_details_event.dart';
import '../bloc/property_details/property_details_state.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/entities/real_estate_form_data.dart';
import 'package:wejha/features/real_estate/add_real_estate/presentation/pages/add_real_estate_page.dart';
import 'package:wejha/features/real_estate/add_real_estate/presentation/bloc/add_real_estate_bloc.dart';
import 'package:wejha/injection_container.dart' as di;

class PropertyDetailsPage extends StatelessWidget {
  final RealEstateFormData? formData;
  
  const PropertyDetailsPage({super.key, this.formData});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PropertyDetailsBloc(),
      child: PropertyDetailsView(formData: formData),
    );
  }
}

class PropertyDetailsView extends StatelessWidget {
  final RealEstateFormData? formData;
  
  const PropertyDetailsView({super.key, this.formData});

  @override
  Widget build(BuildContext context) {
    final primaryColor = AppColors.primary;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'اضافة اعلان',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20.sp),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: 32.h),
              _buildForm(context),
              SizedBox(height: 32.h),
              _buildSubmitButton(context, primaryColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'تفاصيل العقار',
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade900,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'املى هذه التفاصيل لمساعدة الزبائن في التعرف على عقارك الخاص',
          style: TextStyle(
            fontSize: 16.sp,
            color: Colors.grey.shade600,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildForm(BuildContext context) {
    return BlocBuilder<PropertyDetailsBloc, PropertyDetailsState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // City Dropdown
            _buildLabel('المدينة'),
            SizedBox(height: 8.h),
            _buildDropdown<DropdownOption>(
              value: state.selectedCity,
              items: state.cityOptions,
              hintText: 'اختر المدينة',
              onChanged: (val) {
                if (val != null) {
                  context.read<PropertyDetailsBloc>().add(UpdateCity(val));
                }
              },
              itemLabelBuilder: (item) => item.name,
            ),
            SizedBox(height: 20.h),

            // Building Area
            _buildLabel('مساحة البناء'),
            SizedBox(height: 8.h),
            TextField(
              keyboardType: TextInputType.number,
              textAlign: TextAlign.right,
              onChanged: (value) {
                context.read<PropertyDetailsBloc>().add(UpdateArea(value));
              },
              decoration: InputDecoration(
                hintText: '0.00',
                suffixText: 'متر مربع',
                suffixStyle: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                ),
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: AppColors.primary, width: 2),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              ),
            ),
            SizedBox(height: 20.h),

            // Furnishing Dropdown
            _buildLabel('الفرش'),
            SizedBox(height: 8.h),
            _buildDropdown<DropdownOption>(
              value: state.selectedFurnishing,
              items: state.furnishingOptions,
              hintText: 'اختر الفرش',
              onChanged: (val) {
                if (val != null) {
                  context.read<PropertyDetailsBloc>().add(UpdateFurnishing(val));
                }
              },
              itemLabelBuilder: (item) => item.name,
            ),
            SizedBox(height: 20.h),

            // Facade Dropdown
            _buildLabel('الواجهة'),
            SizedBox(height: 8.h),
            _buildDropdown<DropdownOption>(
              value: state.selectedFacade,
              items: state.facadeOptions,
              hintText: 'اختر الواجهة',
              onChanged: (val) {
                if (val != null) {
                  context.read<PropertyDetailsBloc>().add(UpdateFacade(val));
                }
              },
              itemLabelBuilder: (item) => item.name,
            ),
            SizedBox(height: 20.h),

            // Property Type Dropdown
            _buildLabel('نوع العقار'),
            SizedBox(height: 8.h),
            _buildDropdown<DropdownOption>(
              value: state.selectedPropertyType,
              items: state.propertyTypeOptions,
              hintText: 'اختر نوع العقار',
              onChanged: (val) {
                if (val != null) {
                  context.read<PropertyDetailsBloc>().add(UpdatePropertyType(val));
                }
              },
              itemLabelBuilder: (item) => item.name,
            ),
            SizedBox(height: 24.h),

            // Counters (Rooms, Bathrooms, Floor)
            _buildCounterRow(
              context,
              'عدد الغرف',
              state.roomCount,
              (val) => context.read<PropertyDetailsBloc>().add(UpdateRoomCount(val)),
            ),
            SizedBox(height: 16.h),
            _buildCounterRow(
              context,
              'عدد الحمامات',
              state.bathroomCount,
              (val) => context.read<PropertyDetailsBloc>().add(UpdateBathroomCount(val)),
            ),
            SizedBox(height: 16.h),
            _buildCounterRow(
              context,
              'الطابق',
              state.floor,
              (val) => context.read<PropertyDetailsBloc>().add(UpdateFloor(val)),
            ),
            SizedBox(height: 32.h),

            // Payment Type
            _buildLabel('طريقة الدفع'),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: _buildPaymentTypeCheckbox(
                    context,
                    'كاش',
                    'cash',
                    state.paymentType == 'cash',
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildPaymentTypeCheckbox(
                    context,
                    'اقساط',
                    'installments',
                    state.paymentType == 'installments',
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),

            // Main Features
            _buildLabel('المزايا الرئيسية'),
            SizedBox(height: 12.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: state.allMainFeatures.map((feature) {
                final isSelected = state.selectedMainFeatures.contains(feature);
                return _buildChip(
                  context,
                  feature,
                  isSelected,
                  () => context.read<PropertyDetailsBloc>().add(ToggleMainFeature(feature)),
                );
              }).toList(),
            ),
            SizedBox(height: 32.h),

            // Other Features
            _buildLabel('مزايا اخرى'),
            SizedBox(height: 12.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: state.allOtherFeatures.map((feature) {
                final isSelected = state.selectedOtherFeatures.contains(feature);
                return _buildChip(
                  context,
                  feature,
                  isSelected,
                  () => context.read<PropertyDetailsBloc>().add(ToggleOtherFeature(feature)),
                );
              }).toList(),
            ),
            SizedBox(height: 32.h),

            // Description
            _buildLabel('الوصف'),
            SizedBox(height: 8.h),
            TextField(
              maxLines: 4,
              textAlign: TextAlign.right,
              onChanged: (value) {
                context.read<PropertyDetailsBloc>().add(UpdateDescription(value));
              },
              decoration: InputDecoration(
                hintText: 'اكتب هنا',
                alignLabelWithHint: true,
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: AppColors.primary, width: 2),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
        color: Colors.grey.shade700,
      ),
    );
  }

  Widget _buildDropdown<T>({
    required T? value,
    required List<T> items,
    required String hintText,
    required ValueChanged<T?> onChanged,
    required String Function(T) itemLabelBuilder,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      items: items.map((item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(itemLabelBuilder(item)),
        );
      }).toList(),
      onChanged: onChanged,
      hint: Text(hintText),
      icon: Icon(Icons.keyboard_arrow_down, size: 20.sp),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      ),
    );
  }

  Widget _buildCounterRow(
    BuildContext context,
    String label,
    int count,
    ValueChanged<int> onChanged,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.grey.shade800,
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.add, size: 18.sp),
                onPressed: () => onChanged(count + 1),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                color: Colors.grey.shade600,
              ),
              SizedBox(width: 16.w),
              Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 16.w),
              IconButton(
                icon: Icon(Icons.remove, size: 18.sp),
                onPressed: label == 'الطابق'
                    ? () => onChanged(count - 1) // Floor can go negative
                    : (count > 1) // Rooms and bathrooms minimum is 1
                        ? () => onChanged(count - 1)
                        : null,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                color: Colors.grey.shade600,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChip(
    BuildContext context,
    String label,
    bool isSelected,
    VoidCallback onTap,
  ) {
    final primaryColor = AppColors.primary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor.withAlpha((0.1 * 255).round()) : Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected ? primaryColor : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? primaryColor : Colors.grey.shade700,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 13.sp,
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentTypeCheckbox(
    BuildContext context,
    String label,
    String value,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () {
        context.read<PropertyDetailsBloc>().add(UpdatePaymentType(value));
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.background,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSelected)
              Icon(Icons.check_circle, color: AppColors.primary, size: 20.sp),
            if (isSelected) SizedBox(width: 8.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? AppColors.primary : Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context, Color primaryColor) {
    return BlocListener<PropertyDetailsBloc, PropertyDetailsState>(
      listener: (context, state) {
        if (state.isSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم حفظ التفاصيل بنجاح'),
              backgroundColor: Colors.green,
            ),
          );
          // Navigate to next step if needed
        }
      },
      child: BlocBuilder<PropertyDetailsBloc, PropertyDetailsState>(
        builder: (context, state) {
          return SizedBox(
            width: double.infinity,
            height: 56.h,
            child: ElevatedButton(
              onPressed: state.isSubmitting || !state.isValid
                  ? null
                  : () {
                      // Collect all data and navigate to review page
                      final updatedFormData = (formData ?? const RealEstateFormData()).copyWith(
                        city: state.selectedCity?.name,
                        area: state.area,
                        buildingArea: state.area, // Assuming area is building area
                        furnishing: state.selectedFurnishing?.name,
                        facade: state.selectedFacade?.name,
                        propertyType: state.selectedPropertyType?.name,
                        roomCount: state.roomCount,
                        bathroomCount: state.bathroomCount,
                        floor: state.floor,
                        selectedMainFeatures: state.selectedMainFeatures,
                        selectedOtherFeatures: state.selectedOtherFeatures,
                        description: state.description,
                        paymentType: state.paymentType,
                      );
                      
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => BlocProvider(
                            create: (_) => di.sl<AddRealEstateBloc>(),
                            child: AddRealEstatePage(formData: updatedFormData),
                          ),
                        ),
                      );
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                disabledBackgroundColor: AppColors.buttonDisabled,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                elevation: 0,
              ),
              child: state.isSubmitting
                  ? SizedBox(
                      width: 24.w,
                      height: 24.h,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      'التالي',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}

