import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PhotoGalleryWidget extends StatelessWidget {
  PhotoGalleryWidget({super.key});

  final List<Map<String, dynamic>> _galleryPhotos = [
    {
      "id": 1,
      "thumbnail":
          "https://images.unsplash.com/photo-1578768261684-60b878ec71da",
      "semanticLabel":
          "Group of young people celebrating outdoors with raised hands against sunset sky",
    },
    {
      "id": 2,
      "thumbnail":
          "https://images.unsplash.com/photo-1597743622436-c6b5661731e0",
      "semanticLabel":
          "Students in classroom raising hands to answer questions with teacher at blackboard",
    },
    {
      "id": 3,
      "thumbnail":
          "https://img.rocket.new/generatedImages/rocket_gen_img_13f010258-1764669848385.png",
      "semanticLabel":
          "Volunteers distributing food packages to community members in outdoor setting",
    },
    {
      "id": 4,
      "thumbnail":
          "https://images.unsplash.com/photo-1722623256656-a74469d0fa1f",
      "semanticLabel":
          "Person praying with hands clasped in peaceful meditation pose with soft lighting",
    },
    {
      "id": 5,
      "thumbnail":
          "https://images.unsplash.com/photo-1603234052736-3eaedbf2ae2c",
      "semanticLabel":
          "Statue of Mary holding baby Jesus in white marble against blue sky with clouds",
    },
    {
      "id": 6,
      "thumbnail":
          "https://images.unsplash.com/photo-1618508710394-d7790589ab8a",
      "semanticLabel":
          "Gothic cathedral interior with tall arched columns and stained glass windows illuminated by natural light",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CustomIconWidget(
                    iconName: 'photo_library',
                    color: AppTheme.brightPurple,
                    size: 24,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Photo Gallery',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: AppTheme.pureWhite,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  if (AppRoutes.routes.containsKey('/photo-gallery-screen')) {
                    Navigator.of(
                      context,
                      rootNavigator: true,
                    ).pushNamed('/photo-gallery-screen');
                  }
                },
                child: Text(
                  'View All',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.brightPurple,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 2.w,
              mainAxisSpacing: 2.w,
              childAspectRatio: 1,
            ),
            itemCount: _galleryPhotos.length,
            itemBuilder: (context, index) {
              final photo = _galleryPhotos[index];
              return _buildGalleryThumbnail(context, photo);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGalleryThumbnail(
    BuildContext context,
    Map<String, dynamic> photo,
  ) {
    return GestureDetector(
      onTap: () {
        if (AppRoutes.routes.containsKey('/photo-gallery-screen')) {
          Navigator.of(
            context,
            rootNavigator: true,
          ).pushNamed('/photo-gallery-screen');
        }
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: AppTheme.getCardShadow(),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CustomImageWidget(
                imageUrl: photo["thumbnail"],
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
                semanticLabel: photo["semanticLabel"],
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.3),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
