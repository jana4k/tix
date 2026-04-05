import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/ux_utils.dart';

final homeTabProvider = StateProvider<int>((ref) => 1); // Default to 'FOR YOU'

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedTab = ref.watch(homeTabProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: _buildHeader(context),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _buildLocationChip(context),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: _buildCategoryTabs(ref, selectedTab),
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: _buildTabContent(context, selectedTab),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(BuildContext context, int tabIndex) {
    switch (tabIndex) {
      case 0:
        return _buildMoviesTab(context);
      case 2:
        return _buildEventsTab(context);
      case 1:
      default:
        return _buildForYouTab(context);
    }
  }

  Widget _buildForYouTab(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader("ON THE SCREENS"),
        SizedBox(height: 16.h),
        _buildMainCarousel(context),
        SizedBox(height: 32.h),
        _buildSectionHeader("TALK OF THE TOWN"),
        SizedBox(height: 16.h),
        _buildHorizontalList(isEvent: true),
        SizedBox(height: 32.h),
        _buildSectionHeader("TOP TAMIL MOVIES NEAR YOU"),
        SizedBox(height: 16.h),
        _buildMovieGrid(context),
        SizedBox(height: 40.h),
      ],
    );
  }

  Widget _buildMoviesTab(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader("BLOCKBUSTERS OF THE SEASON"),
        SizedBox(height: 16.h),
        _buildMovieGrid(context, itemCount: 6),
        SizedBox(height: 32.h),
        _buildSectionHeader("ON THE SCREENS"),
        SizedBox(height: 16.h),
        _buildMainCarousel(context),
        SizedBox(height: 40.h),
      ],
    );
  }

  Widget _buildEventsTab(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader("TALK OF THE TOWN"),
        SizedBox(height: 16.h),
        _buildHorizontalList(height: 280, isEvent: true),
        SizedBox(height: 32.h),
        _buildSectionHeader("EVENTS HAPPENING AROUND YOU"),
        SizedBox(height: 16.h),
        _buildMovieGrid(context, isEvent: true),
        SizedBox(height: 40.h),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning',
              style: TextStyle(color: Colors.grey, fontSize: 14.sp),
            ),
            Text(
              'Vijay Karthik',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Row(
          children: [
            AppScaleTransition(
              onTap: () => context.push('/search'),
              child: const _CircleIconButton(icon: Icons.search),
            ),
            SizedBox(width: 12.w),
            AppScaleTransition(
              onTap: () => context.push('/map'),
              child: const _CircleIconButton(icon: Icons.person_outline),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLocationChip(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: GestureDetector(
        onTap: () => context.push('/search'),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.darkGrey),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_on, color: AppColors.primary, size: 16.sp),
              SizedBox(width: 6.w),
              Text(
                'Chennai',
                style: TextStyle(color: Colors.white, fontSize: 14.sp),
              ),
              SizedBox(width: 4.w),
              Icon(Icons.keyboard_arrow_down, color: Colors.grey, size: 16.sp),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs(WidgetRef ref, int selectedTab) {
    return Row(
      children: [
        Expanded(
          child: _CategoryTab(
            title: 'MOVIES',
            icon: Icons.movie_outlined,
            isActive: selectedTab == 0,
            onTap: () {
              HapticFeedback.lightImpact();
              ref.read(homeTabProvider.notifier).state = 0;
            },
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: _CategoryTab(
            title: 'FOR YOU',
            icon: Icons.auto_awesome,
            isActive: selectedTab == 1,
            onTap: () {
              HapticFeedback.lightImpact();
              ref.read(homeTabProvider.notifier).state = 1;
            },
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: _CategoryTab(
            title: 'EVENTS',
            icon: Icons.event,
            isActive: selectedTab == 2,
            onTap: () {
              HapticFeedback.lightImpact();
              ref.read(homeTabProvider.notifier).state = 2;
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.darkGrey,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 11.sp,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildMainCarousel(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/movie-details'),
      child: Container(
        height: 220.h,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.1),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Hero(
                tag: 'carousel_poster_main',
                child: Image.network(
                  'https://picsum.photos/800/400?random=slide1',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.8),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 20.h,
                left: 20.w,
                right: 20.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kantara: A Legend',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18.sp,
                          ),
                        ),
                        Text(
                          'UA16+ | Tamil | 2h 49m',
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () => context.push('/movie-details'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                      ),
                      child: Text(
                        'Book now',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHorizontalList({double height = 240, bool isEvent = false}) {
    return SizedBox(
      height: height.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: 4,
        separatorBuilder: (_, __) => SizedBox(width: 16.w),
        itemBuilder: (context, index) {
          return Container(
            width: 180.w,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.darkGrey),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: Image.network(
                      'https://picsum.photos/300/400?random=$index',
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(12.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isEvent ? 'A.R Rahman Live' : 'Movie Title',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        isEvent ? 'Chennai | Rs. 2999' : 'Drama | Tamil',
                        style: TextStyle(color: Colors.grey, fontSize: 11.sp),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMovieGrid(
    BuildContext context, {
    int itemCount = 4,
    bool isEvent = false,
  }) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () => context.push('/movie-details'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Hero(
                    tag: isEvent ? 'event_$index' : 'movie_$index',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        'https://picsum.photos/400/600?random=${index + 10}',
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                isEvent ? 'Upcoming Event' : 'Aarpaavam Pollathadhu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4.h),
              Text(
                isEvent ? 'Concert' : 'UA | Tamil',
                style: TextStyle(color: Colors.grey, fontSize: 11.sp),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;

  const _CircleIconButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.darkGrey),
      ),
      child: Icon(icon, color: Colors.white, size: 22.sp),
    );
  }
}

class _CategoryTab extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _CategoryTab({
    required this.title,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isActive ? AppColors.primary : AppColors.darkGrey,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive ? Colors.black : Colors.grey,
              size: 18.sp,
            ),
            SizedBox(width: 8.w),
            Text(
              title,
              style: TextStyle(
                color: isActive ? Colors.black : Colors.grey,
                fontSize: 11.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
