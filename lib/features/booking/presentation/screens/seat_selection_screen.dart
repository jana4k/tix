import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';
import '../../../../core/app_colors.dart';
import '../../../../core/ux_utils.dart';

class SeatSelectionScreen extends StatefulWidget {
  const SeatSelectionScreen({super.key});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  final List<String> selectedSeats = [];
  final double seatPrice = 250.0;

  void _toggleSeat(String seatId) {
    HapticFeedback.selectionClick();
    setState(() {
      if (selectedSeats.contains(seatId)) {
        selectedSeats.remove(seatId);
      } else {
        selectedSeats.add(seatId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          children: [
            Text(
              'Kantara: A Legend',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            Text(
              'PVR: SPI Cinemas, Chennai',
              style: TextStyle(fontSize: 12.sp, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.map_outlined, color: Colors.white),
            onPressed: () => context.push('/map'),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 20.h),
          _buildScreenCurve(),
          SizedBox(height: 40.h),
          Expanded(child: _buildSeatGrid()),
          _buildLegend(),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildScreenCurve() {
    return Column(
      children: [
        CustomPaint(size: Size(300.w, 40.h), painter: _ScreenPainter()),
        Text(
          'SCREEN THIS WAY',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 10.sp,
            letterSpacing: 4,
          ),
        ),
      ],
    );
  }

  Widget _buildSeatGrid() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 10,
          mainAxisSpacing: 10.h,
          crossAxisSpacing: 10.w,
        ),
        itemCount: 100,
        itemBuilder: (context, index) {
          int row = index ~/ 10;
          int col = index % 10;
          String seatId = '${String.fromCharCode(65 + row)}${col + 1}';

          bool isOccupied = (index % 7 == 0 || index % 11 == 0);
          bool isSelected = selectedSeats.contains(seatId);

          return GestureDetector(
            onTap: isOccupied ? null : () => _toggleSeat(seatId),
            child: Container(
              decoration: BoxDecoration(
                color: isOccupied
                    ? AppColors.darkGrey
                    : isSelected
                    ? AppColors.primary
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isOccupied
                      ? Colors.transparent
                      : isSelected
                      ? AppColors.primary
                      : AppColors.darkGrey,
                ),
              ),
              child: Center(
                child: Text(
                  seatId,
                  style: TextStyle(
                    color: isOccupied || isSelected
                        ? Colors.black
                        : Colors.grey,
                    fontSize: 8.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLegend() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _LegendItem(
            color: Colors.transparent,
            borderColor: AppColors.darkGrey,
            label: 'Available',
          ),
          SizedBox(width: 24.w),
          _LegendItem(color: AppColors.primary, label: 'Selected'),
          SizedBox(width: 24.w),
          _LegendItem(color: AppColors.darkGrey, label: 'Occupied'),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 40.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${selectedSeats.length} Seats Selected',
                style: TextStyle(color: Colors.grey, fontSize: 12.sp),
              ),
              SizedBox(height: 4.h),
              Text(
                'Rs. ${(selectedSeats.length * seatPrice).toStringAsFixed(0)}',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          AppScaleTransition(
            onTap: selectedSeats.isEmpty
                ? null
                : () {
                    HapticFeedback.mediumImpact();
                    context.push('/confirmation');
                  },
            child: ElevatedButton(
              onPressed: null,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                disabledBackgroundColor: AppColors.primary,
                disabledForegroundColor: Colors.black,
              ),
              child: Text(
                'Book Now',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final Color? borderColor;
  final String label;
  const _LegendItem({
    required this.color,
    this.borderColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16.w,
          height: 16.w,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: borderColor != null
                ? Border.all(color: borderColor!)
                : null,
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          label,
          style: TextStyle(color: Colors.grey, fontSize: 12.sp),
        ),
      ],
    );
  }
}

class _ScreenPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(0, size.height);
    path.quadraticBezierTo(size.width / 2, -20, size.width, size.height);

    canvas.drawPath(path, paint);

    // Gradient glow below curve
    final glowPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.primary.withValues(alpha: 0.3), Colors.transparent],
      ).createShader(Rect.fromLTRB(0, 0, size.width, size.height));

    canvas.drawPath(
      path
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height),
      glowPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
