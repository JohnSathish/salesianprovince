import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/app_export.dart';
import '../../services/wordpress_service.dart';

class HousesScreen extends StatefulWidget {
  const HousesScreen({super.key});

  @override
  State<HousesScreen> createState() => _HousesScreenState();
}

class _HousesScreenState extends State<HousesScreen> {
  final _wordPressService = WordPressService.instance;
  List<Map<String, dynamic>> _houses = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadHouses();
  }

  Future<void> _loadHouses() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final houses = await _wordPressService.fetchHouses(perPage: 50);
      if (mounted) {
        setState(() {
          _houses = houses;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading houses: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleRefresh() async {
    await _loadHouses();
  }

  void _openHouseDetail(Map<String, dynamic> house) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HouseDetailScreen(house: house),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: const Text('Houses'),
        backgroundColor: AppTheme.cardDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pushReplacementNamed('/home-screen');
          },
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
              ? _buildErrorView()
              : _houses.isEmpty
                  ? _buildEmptyView()
                  : RefreshIndicator(
                      onRefresh: _handleRefresh,
                      child: ListView.separated(
                        padding: EdgeInsets.all(4.w),
                        itemCount: _houses.length,
                        separatorBuilder: (context, index) => SizedBox(height: 3.w),
                        itemBuilder: (context, index) {
                          return _buildHouseCard(_houses[index], theme);
                        },
                      ),
                    ),
    );
  }

  Widget _buildHouseCard(Map<String, dynamic> house, ThemeData theme) {
    final acf = house['acf'] as Map<String, dynamic>? ?? {};
    final houseImage = acf['featured_image_url'] ?? 
                       _wordPressService.getFeaturedImageUrl(house) ?? 
                       'https://via.placeholder.com/400x300?text=House+Image';
    
    final title = house['title']?['rendered'] ?? 'Salesian House';
    final address = acf['house_address'] ?? '';
    final rectorName = acf['rector_name'] ?? '';

    return GestureDetector(
      onTap: () => _openHouseDetail(house),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardDark,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppTheme.getCardShadow(),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // House image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: CustomImageWidget(
                imageUrl: houseImage,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            // House details
            Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // House name
                  Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  if (rectorName.isNotEmpty) ...[
                    SizedBox(height: 1.h),
                    Row(
                      children: [
                        const Icon(
                          Icons.person,
                          color: AppTheme.brightPurple,
                          size: 18,
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            'Rector: $rectorName',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppTheme.softGray,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],

                  if (address.isNotEmpty) ...[
                    SizedBox(height: 1.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: AppTheme.brightPurple,
                          size: 18,
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            address,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppTheme.softGray,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],

                  SizedBox(height: 2.h),

                  // View details button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _openHouseDetail(house),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('View Details'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.home_outlined,
            size: 80,
            color: AppTheme.softGray.withOpacity(0.5),
          ),
          SizedBox(height: 2.h),
          Text(
            'No Houses Found',
            style: TextStyle(
              color: AppTheme.softGray,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Houses will appear here',
            style: TextStyle(
              color: AppTheme.softGray.withOpacity(0.7),
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 80,
            color: Colors.red.withOpacity(0.5),
          ),
          SizedBox(height: 2.h),
          Text(
            'Failed to Load Houses',
            style: TextStyle(
              color: AppTheme.softGray,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          ElevatedButton(
            onPressed: _loadHouses,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.brightPurple,
            ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

// House Detail Screen
class HouseDetailScreen extends StatelessWidget {
  final Map<String, dynamic> house;

  const HouseDetailScreen({super.key, required this.house});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final acf = house['acf'] as Map<String, dynamic>? ?? {};
    
    final title = house['title']?['rendered'] ?? 'Salesian House';
    final content = house['content']?['rendered'] ?? '';
    final houseImage = acf['featured_image_url'] ?? 
                       WordPressService.instance.getFeaturedImageUrl(house) ?? 
                       'https://via.placeholder.com/400x300?text=House+Image';
    
    final address = acf['house_address'] ?? '';
    final phone = acf['house_phone'] ?? '';
    final email = acf['house_email'] ?? '';
    final rectorName = acf['rector_name'] ?? '';

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppTheme.cardDark,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // House image
            CustomImageWidget(
              imageUrl: houseImage,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            // House details
            Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // House name
                  Text(
                    title,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  if (rectorName.isNotEmpty) ...[
                    SizedBox(height: 2.h),
                    _buildInfoRow(
                      Icons.person,
                      'Rector',
                      rectorName,
                      theme,
                    ),
                  ],

                  if (address.isNotEmpty) ...[
                    SizedBox(height: 2.h),
                    _buildInfoRow(
                      Icons.location_on,
                      'Address',
                      address,
                      theme,
                      onTap: () => _openMaps(address),
                    ),
                  ],

                  if (phone.isNotEmpty) ...[
                    SizedBox(height: 2.h),
                    _buildInfoRow(
                      Icons.phone,
                      'Phone',
                      phone,
                      theme,
                      onTap: () => _makePhoneCall(phone),
                    ),
                  ],

                  if (email.isNotEmpty) ...[
                    SizedBox(height: 2.h),
                    _buildInfoRow(
                      Icons.email,
                      'Email',
                      email,
                      theme,
                      onTap: () => _sendEmail(email),
                    ),
                  ],

                  if (content.isNotEmpty) ...[
                    SizedBox(height: 3.h),
                    Text(
                      'About',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: AppTheme.pureWhite,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      WordPressService.instance.stripHtmlTags(content),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.softGray,
                        height: 1.5,
                      ),
                    ),
                  ],

                  SizedBox(height: 3.h),

                  // Action buttons
                  Row(
                    children: [
                      if (phone.isNotEmpty)
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _makePhoneCall(phone),
                            icon: const Icon(Icons.phone),
                            label: const Text('Call'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: EdgeInsets.symmetric(vertical: 1.5.h),
                            ),
                          ),
                        ),
                      if (phone.isNotEmpty && email.isNotEmpty) SizedBox(width: 3.w),
                      if (email.isNotEmpty)
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _sendEmail(email),
                            icon: const Icon(Icons.email),
                            label: const Text('Email'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.brightPurple,
                              padding: EdgeInsets.symmetric(vertical: 1.5.h),
                            ),
                          ),
                        ),
                    ],
                  ),

                  if (address.isNotEmpty) ...[
                    SizedBox(height: 2.h),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _openMaps(address),
                        icon: const Icon(Icons.map),
                        label: const Text('Open in Maps'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentPurple,
                          padding: EdgeInsets.symmetric(vertical: 1.5.h),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value,
    ThemeData theme, {
    VoidCallback? onTap,
  }) {
    final widget = Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.cardDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.brightPurple.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.brightPurple.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: AppTheme.brightPurple,
              size: 20,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: AppTheme.softGray,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  value,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.pureWhite,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null)
            Icon(
              Icons.arrow_forward_ios,
              color: AppTheme.softGray,
              size: 16,
            ),
        ],
      ),
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: widget,
      );
    }

    return widget;
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      debugPrint('Could not launch $phoneUri');
    }
  }

  Future<void> _sendEmail(String email) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Inquiry from Salesian Province App',
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      debugPrint('Could not launch $emailUri');
    }
  }

  Future<void> _openMaps(String address) async {
    final Uri mapsUri = Uri(
      scheme: 'https',
      host: 'www.google.com',
      path: '/maps/search/',
      queryParameters: {'api': '1', 'query': address},
    );
    if (await canLaunchUrl(mapsUri)) {
      await launchUrl(mapsUri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Could not launch $mapsUri');
    }
  }
}
