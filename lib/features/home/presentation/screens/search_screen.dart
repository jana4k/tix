import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/app_colors.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Enter your location',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(color: AppColors.darkGrey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
              ),
            ),
          ),
          SizedBox(height: 32.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(children: [Expanded(child: _buildPopularCities())]),
          ),
          SizedBox(height: 24.h),
          const Divider(color: AppColors.darkGrey, thickness: 1),
          Expanded(child: _buildAllCities()),
        ],
      ),
    );
  }

  Widget _buildPopularCities() {
    final cities = [
      {'name': 'Mumbai', 'icon': Icons.account_balance},
      {'name': 'Delhi', 'icon': Icons.location_city},
      {'name': 'Bengaluru', 'icon': Icons.business},
      {'name': 'Hyderabad', 'icon': Icons.foundation},
      {'name': 'Kolkata', 'icon': Icons.apartment},
      {'name': 'Chennai', 'icon': Icons.temple_hindu},
      {'name': 'Kochi', 'icon': Icons.directions_boat},
      {'name': 'Trivandrum', 'icon': Icons.temple_hindu},
    ];

    return Wrap(
      spacing: 20.w,
      runSpacing: 20.h,
      alignment: WrapAlignment.start,
      children: cities
          .map(
            (city) => _CityIconItem(
              name: city['name'] as String,
              icon: city['icon'] as IconData,
            ),
          )
          .toList(),
    );
  }

  Widget _buildAllCities() {
    final allCities = [
      'Abohar',
      'Abu Road',
      'Achampet',
      'Acharapakkam',
      'Addanki',
      'Adilabad',
      'Adipur',
      'Adoni',
      'Adoor',
      'Agar',
      'Agartala',
      'Agra',
      'Ahmedabad',
    ];
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: allCities.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(
            allCities[index],
            style: TextStyle(color: Colors.grey.shade400, fontSize: 16.sp),
          ),
          onTap: () => context.pop(),
          trailing: Icon(
            Icons.chevron_right,
            color: AppColors.darkGrey,
            size: 20.sp,
          ),
        );
      },
    );
  }
}

class _CityIconItem extends StatelessWidget {
  final String name;
  final IconData icon;

  const _CityIconItem({required this.name, required this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70.w,
      child: Column(
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.darkGrey),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.grey.shade400, size: 24.sp),
          ),
          SizedBox(height: 8.h),
          Text(
            name,
            style: TextStyle(
              color: Colors.white,
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
