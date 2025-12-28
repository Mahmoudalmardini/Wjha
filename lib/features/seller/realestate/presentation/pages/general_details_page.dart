import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wejha/core/theme/app_colors.dart';
import '../bloc/general_details/general_details_bloc.dart';
import '../bloc/general_details/general_details_event.dart';
import '../bloc/general_details/general_details_state.dart';
import 'property_details_page.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/entities/real_estate_form_data.dart';

class GeneralDetailsPage extends StatelessWidget {
  final RealEstateFormData? formData;
  
  const GeneralDetailsPage({super.key, this.formData});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GeneralDetailsBloc(),
      child: GeneralDetailsView(formData: formData),
    );
  }
}

class GeneralDetailsView extends StatelessWidget {
  final RealEstateFormData? formData;
  
  const GeneralDetailsView({super.key, this.formData});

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
          'تفاصيل عامة',
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade900,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'املئ هذه التفاصيل لمساعدة الزبائن في التعرف على عقارك الخاص',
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
    return BlocBuilder<GeneralDetailsBloc, GeneralDetailsState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main Address Field
            _buildLabel('العنوان الرئيسي'),
            SizedBox(height: 8.h),
            TextField(
              onChanged: (value) {
                context.read<GeneralDetailsBloc>().add(UpdateMainAddress(value));
              },
              decoration: InputDecoration(
                hintText: 'عنوان العقار',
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

            // Location Field
            _buildLabel('الموقع'),
            SizedBox(height: 8.h),
            TextField(
              onChanged: (value) {
                context.read<GeneralDetailsBloc>().add(UpdateLocation(value));
              },
              decoration: InputDecoration(
                hintText: 'انقر لتحديد الموقع',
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
                prefixIcon: Icon(
                  Icons.location_on,
                  color: AppColors.primary,
                  size: 20.sp,
                ),
              ),
            ),
            SizedBox(height: 20.h),

            // Price Field with Currency
            _buildLabel('السعر'),
            SizedBox(height: 8.h),
            Row(
              children: [
                // Price Input (appears on visual right in RTL)
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.right,
                    onChanged: (value) {
                      context.read<GeneralDetailsBloc>().add(UpdatePrice(value));
                    },
                    decoration: InputDecoration(
                      hintText: '0.00',
                      filled: true,
                      fillColor: AppColors.background,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(12.r),
                          bottomRight: Radius.circular(12.r),
                        ),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(12.r),
                          bottomRight: Radius.circular(12.r),
                        ),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(12.r),
                          bottomRight: Radius.circular(12.r),
                        ),
                        borderSide: BorderSide(color: AppColors.primary, width: 2),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    ),
                  ),
                ),
                // Currency Dropdown (appears on visual left in RTL)
                Container(
                  width: 80.w,
                  height: 56.h,
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12.r),
                      bottomLeft: Radius.circular(12.r),
                    ),
                    border: Border(
                      left: BorderSide(color: Colors.grey.shade200),
                    ),
                  ),
                  child: BlocBuilder<GeneralDetailsBloc, GeneralDetailsState>(
                    builder: (context, state) {
                      return DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: state.selectedCurrency,
                          isExpanded: true,
                          icon: Icon(Icons.keyboard_arrow_down, size: 20.sp),
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          items: state.currencyOptions.map((String currency) {
                            return DropdownMenuItem<String>(
                              value: currency,
                              child: Text(
                                currency,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.black,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              context.read<GeneralDetailsBloc>().add(UpdateCurrency(newValue));
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),

            // Payment Type Radio Buttons
            _buildLabel('طريقة الدفع'),
            SizedBox(height: 12.h),
            BlocBuilder<GeneralDetailsBloc, GeneralDetailsState>(
              builder: (context, state) {
                return Row(
                  children: [
                    // Cash Radio Button
                    Expanded(
                      child: _buildRadioButton(
                        context: context,
                        label: 'كاش',
                        value: GeneralDetailsState.paymentTypeCash,
                        selectedValue: state.paymentType,
                        onChanged: () {
                          context.read<GeneralDetailsBloc>().add(
                            UpdatePaymentType(GeneralDetailsState.paymentTypeCash),
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 16.w),
                    // Installments Radio Button
                    Expanded(
                      child: _buildRadioButton(
                        context: context,
                        label: 'اقساط (على دفعات)',
                        value: GeneralDetailsState.paymentTypeInstallments,
                        selectedValue: state.paymentType,
                        onChanged: () {
                          context.read<GeneralDetailsBloc>().add(
                            UpdatePaymentType(GeneralDetailsState.paymentTypeInstallments),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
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

  Widget _buildRadioButton({
    required BuildContext context,
    required String label,
    required String value,
    required String selectedValue,
    required VoidCallback onChanged,
  }) {
    final isSelected = selectedValue == value;
    final primaryColor = AppColors.primary;

    return InkWell(
      onTap: onChanged,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? primaryColor : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20.w,
              height: 20.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? primaryColor : Colors.grey.shade400,
                  width: 2,
                ),
                color: isSelected ? primaryColor : Colors.transparent,
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      size: 14.sp,
                      color: Colors.white,
                    )
                  : null,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? primaryColor : Colors.grey.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context, Color primaryColor) {
    return BlocBuilder<GeneralDetailsBloc, GeneralDetailsState>(
      builder: (context, state) {
        return SizedBox(
          width: double.infinity,
          height: 56.h,
          child: ElevatedButton(
            onPressed: !state.isValid
                ? null
                : () {
                    // Update formData with general details and navigate to Property Details page
                    final updatedFormData = (formData ?? const RealEstateFormData()).copyWith(
                      mainAddress: state.mainAddress,
                      location: state.location,
                      price: state.price,
                      selectedCurrency: state.selectedCurrency,
                      paymentType: state.paymentType,
                    );
                    
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => PropertyDetailsPage(
                          formData: updatedFormData,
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
            child: Text(
              'التالي',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }
}

