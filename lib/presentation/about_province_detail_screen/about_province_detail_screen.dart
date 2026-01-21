import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/app_export.dart';

class AboutProvinceDetailScreen extends StatelessWidget {
  const AboutProvinceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: const Text('About the Province'),
        backgroundColor: AppTheme.cardDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pushReplacementNamed('/home-screen');
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero Image
            Container(
              height: 250,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.brightPurple.withOpacity(0.8),
                    AppTheme.accentPurple.withOpacity(0.6),
                  ],
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      Icons.church,
                      size: 100,
                      color: AppTheme.pureWhite.withOpacity(0.3),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Province of Mary Help',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: AppTheme.pureWhite,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          'of Christians Guwahati',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: AppTheme.pureWhite,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          'Salesians of Don Bosco',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: AppTheme.pureWhite.withOpacity(0.9),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // History Section
                  _buildSectionTitle(context, '📜 Our History'),
                  _buildContentCard(
                    context,
                    'The birth of the Province of Guwahati in 1959 from the Mother Province of North India was both timely and momentous. It was the tangible sign from above of the divine sanction that accompanied at every step the heroic feast of the Salesian pioneers who engendered the Assam Mission miracle.\n\nOn 21st July, 1921, Fr. Paul Albera, Rector Major of the Salesians, acceding to the repeated request of Propaganda Fide, accepted the Assam Mission, reiterating St. Peter\'s words to Christ, "In verbo autem tuo laxabo rete" (at your words I will let down the net, Luke 5:5).',
                  ),

                  SizedBox(height: 3.h),

                  // Mission Section
                  _buildSectionTitle(context, '🎯 Our Mission'),
                  _buildContentCard(
                    context,
                    'We the Salesians of Don Bosco live in communities that are actively engaged in the world of youth. We are members of the Church and work in harmony with its teachings. Prayer and obedience to the Spirit of God are the foundation of our service.\n\nOur preferential option is to work among the poor and abandoned youth of society. Becoming "signs and bearers of God\'s love" is our path to holiness – a journey each of us has chosen to make with the young!',
                  ),

                  SizedBox(height: 3.h),

                  // Vision Section
                  _buildSectionTitle(context, '✨ Our Vision'),
                  _buildContentCard(
                    context,
                    'Education and evangelization are at the centre of our mission. The pastoral-educative service that we want to carry out is directed to the integral development of the person. The first and principal beneficiaries of our mission are the young, especially the poorest of them, young workers and those preparing themselves for work, and apostolic vocations.',
                  ),

                  SizedBox(height: 3.h),

                  // Visit Website Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _openWebsite(context),
                      icon: const Icon(Icons.language),
                      label: const Text('VISIT OFFICIAL WEBSITE'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.brightPurple,
                        foregroundColor: AppTheme.pureWhite,
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 4.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 2.h),
      child: Text(
        title,
        style: theme.textTheme.titleLarge?.copyWith(
          color: AppTheme.pureWhite,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildContentCard(BuildContext context, String content) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.cardDark,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.getCardShadow(),
      ),
      child: Text(
        content,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: AppTheme.softGray,
          height: 1.8,
          fontSize: 15,
        ),
        textAlign: TextAlign.justify,
      ),
    );
  }

  Future<void> _openWebsite(BuildContext context) async {
    const url = 'https://donboscoguwahati.org/index.php/about-province/about-the-province/';
    final uri = Uri.parse(url);

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not open website')),
          );
        }
      }
    } catch (e) {
      debugPrint('Error opening website: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }
}
