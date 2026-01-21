import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../services/wordpress_service.dart';
import '../../../models/birthday_wish.dart';

class BirthdayWishesWidget extends StatefulWidget {
  const BirthdayWishesWidget({super.key});

  @override
  State<BirthdayWishesWidget> createState() => _BirthdayWishesWidgetState();
}

class _BirthdayWishesWidgetState extends State<BirthdayWishesWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _confettiController;
  int? _selectedCardIndex;

  List<Map<String, dynamic>> _birthdayMembers = [];
  bool _isLoading = true;
  final _wordPressService = WordPressService.instance;

  @override
  void initState() {
    super.initState();
    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _loadBirthdays();
  }

  /// Load birthdays from WordPress
  Future<void> _loadBirthdays() async {
    try {
      setState(() => _isLoading = true);
      
      final birthdaysData = await _wordPressService.fetchBirthdays(perPage: 10);
      
      if (birthdaysData.isNotEmpty) {
        final birthdays = birthdaysData
            .map((data) => BirthdayWish.fromJson(data).toMap())
            .toList();
        
        if (mounted) {
          setState(() {
            _birthdayMembers = birthdays;
            _isLoading = false;
          });
        }
      } else {
        // Use fallback data if no birthdays found
        _loadFallbackData();
      }
    } catch (e) {
      debugPrint('Error loading birthdays: $e');
      _loadFallbackData();
    }
  }

  /// Load fallback data if WordPress fetch fails
  void _loadFallbackData() {
    if (mounted) {
      setState(() {
        _birthdayMembers = [
          {
            "id": 1,
            "name": "Fr. John D'Souza",
            "photo": "https://img.rocket.new/generatedImages/rocket_gen_img_19158bc20-1763300218404.png",
            "semanticLabel": "Portrait of Salesian priest",
            "date": "20 January",
            "message": "Wishing you a blessed birthday filled with God's grace",
          },
        ];
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _handleCardTap(int index) {
    setState(() => _selectedCardIndex = index);
    _confettiController.forward(from: 0.0);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _selectedCardIndex = null);
      }
    });
  }

  String _getBirthdayLabel(String dateStr) {
    try {
      // Parse the date string (format: "DD Month" or similar)
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      
      // Try to parse the birthday date
      // Assuming format like "22 January"
      final parts = dateStr.split(' ');
      if (parts.length >= 2) {
        final day = int.tryParse(parts[0]);
        final monthName = parts[1];
        
        if (day != null) {
          // Map month names to numbers
          const monthMap = {
            'january': 1, 'february': 2, 'march': 3, 'april': 4,
            'may': 5, 'june': 6, 'july': 7, 'august': 8,
            'september': 9, 'october': 10, 'november': 11, 'december': 12,
          };
          
          final month = monthMap[monthName.toLowerCase()];
          if (month != null) {
            final birthdayThisYear = DateTime(now.year, month, day);
            
            if (birthdayThisYear.year == today.year &&
                birthdayThisYear.month == today.month &&
                birthdayThisYear.day == today.day) {
              return 'BIRTHDAY TODAY';
            } else {
              return 'UPCOMING BIRTHDAY';
            }
          }
        }
      }
    } catch (e) {
      debugPrint('Error parsing birthday date: $e');
    }
    
    return 'BIRTHDAY';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Don't show widget if no birthdays and not loading
    if (!_isLoading && _birthdayMembers.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            children: [
              CustomIconWidget(
                iconName: 'cake',
                color: AppTheme.brightPurple,
                size: 24,
              ),
              SizedBox(width: 2.w),
              Text(
                'Birthday Wishes',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppTheme.pureWhite,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h),
        SizedBox(
          height: 32.h,
          child: _isLoading
              ? Center(
                  child: CircularProgressIndicator(
                    color: AppTheme.brightPurple,
                  ),
                )
              : ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  scrollDirection: Axis.horizontal,
                  itemCount: _birthdayMembers.length,
                  separatorBuilder: (context, index) => SizedBox(width: 3.w),
                  itemBuilder: (context, index) {
                    final member = _birthdayMembers[index];
                    return _buildBirthdayCard(context, member, index, theme);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildBirthdayCard(
    BuildContext context,
    Map<String, dynamic> member,
    int index,
    ThemeData theme,
  ) {
    final isSelected = _selectedCardIndex == index;

    return GestureDetector(
      onTap: () => _handleCardTap(index),
      child: Stack(
        children: [
          Container(
            width: 78.w,
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.brightPurple,
                  AppTheme.accentPurple,
                  const Color(0xFF6D28D9),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.brightPurple.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Decorative top element with dynamic label
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.6.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.celebration,
                        color: AppTheme.pureWhite,
                        size: 14,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        _getBirthdayLabel(member["date"]),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: AppTheme.pureWhite,
                          fontWeight: FontWeight.w700,
                          fontSize: 10,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: 1.5.h),
                
                // Photo with enhanced styling
                Container(
                  width: 20.w,
                  height: 20.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.pureWhite, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: CustomImageWidget(
                      imageUrl: member["photo"],
                      width: 20.w,
                      height: 20.w,
                      fit: BoxFit.cover,
                      semanticLabel: member["semanticLabel"],
                    ),
                  ),
                ),
                
                SizedBox(height: 1.5.h),
                
                // Name with enhanced styling
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  child: Text(
                    member["name"],
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                
                SizedBox(height: 0.8.h),
                
                // Date badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.5.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.cake_outlined,
                        color: AppTheme.pureWhite,
                        size: 14,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        member["date"],
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppTheme.pureWhite,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: 0.8.h),
                
                // Message - COMPLETELY CONTAINED
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 70.w,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Text(
                      member["message"],
                      style: TextStyle(
                        color: AppTheme.pureWhite.withOpacity(0.95),
                        fontStyle: FontStyle.italic,
                        height: 1.1,
                        fontSize: 9,
                        letterSpacing: 0.1,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Confetti Animation Overlay
          isSelected
              ? Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _confettiController,
                    builder: (context, child) {
                      return CustomPaint(
                        painter: ConfettiPainter(_confettiController.value),
                      );
                    },
                  ),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}

class ConfettiPainter extends CustomPainter {
  final double progress;

  ConfettiPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    final colors = [
      AppTheme.alertYellow,
      AppTheme.successGreen,
      AppTheme.brightPurple,
      AppTheme.pureWhite,
    ];

    for (int i = 0; i < 30; i++) {
      final x = (size.width * (i % 6) / 6) + (progress * size.width * 0.2);
      final y = progress * size.height;
      final color = colors[i % colors.length];

      paint.color = color.withValues(alpha: 1.0 - progress);
      canvas.drawCircle(Offset(x, y), 4.0, paint);
    }
  }

  @override
  bool shouldRepaint(ConfettiPainter oldDelegate) => true;
}
