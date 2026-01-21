import 'package:flutter/material.dart';
import '../presentation/pdf_viewer_screen/pdf_viewer_screen.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/news_screen/news_screen.dart';
import '../presentation/event_detail_screen/event_detail_screen.dart';
import '../presentation/profile_screen/profile_screen.dart';
import '../presentation/profile_update_screen/profile_update_screen.dart';
import '../presentation/home_screen/home_screen.dart';
import '../presentation/notifications_screen/notifications_screen.dart';
import '../presentation/photo_gallery_screen/photo_gallery_screen.dart';
import '../presentation/gallery_screen/gallery_screen.dart';
import '../presentation/houses_screen/houses_screen.dart';
import '../presentation/article_detail_screen/article_detail_screen.dart';
import '../presentation/contact_screen/contact_screen.dart';
import '../presentation/about_province_detail_screen/about_province_detail_screen.dart';
import '../presentation/provincial_message_detail_screen/provincial_message_detail_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String pdfViewer = '/pdf-viewer-screen';
  static const String splash = '/splash-screen';
  static const String news = '/news-screen';
  static const String eventDetail = '/event-detail-screen';
  static const String profile = '/profile-screen';
  static const String profileUpdate = '/profile-update-screen';
  static const String home = '/home-screen';
  static const String notifications = '/notifications-screen';
  static const String photoGallery = '/photo-gallery-screen';
  static const String gallery = '/gallery-screen';
  static const String houses = '/houses-screen';
  static const String articleDetail = '/article-detail-screen';
  static const String contact = '/contact-screen';
  static const String aboutProvinceDetail = '/about-province-detail-screen';
  static const String provincialMessageDetail = '/provincial-message-detail';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    pdfViewer: (context) => const PdfViewerScreen(),
    splash: (context) => const SplashScreen(),
    news: (context) => const NewsScreen(),
    eventDetail: (context) => const EventDetailScreen(),
    profile: (context) => const ProfileScreen(),
    profileUpdate: (context) => const ProfileUpdateScreen(),
    home: (context) => const HomeScreen(),
    notifications: (context) => const NotificationsScreen(),
    photoGallery: (context) => const PhotoGalleryScreen(),
    gallery: (context) => const GalleryScreen(),
    houses: (context) => const HousesScreen(),
    articleDetail: (context) => const ArticleDetailScreen(),
    contact: (context) => const ContactScreen(),
    aboutProvinceDetail: (context) => const AboutProvinceDetailScreen(),
    provincialMessageDetail: (context) => const ProvincialMessageDetailScreen(),
    // TODO: Add your other routes here
  };
}
