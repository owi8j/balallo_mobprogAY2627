import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_font.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.timeAgo,
    this.isUnread = false,
    this.onTap,
    this.profileImage,
  });

  final String name;
  final String post;
  final String description;
  final String? timeAgo;
  final bool isUnread;
  final VoidCallback? onTap;
  final String? profileImage;

  static const Map<String, String> _profileImages = {
    'Test': 'assets/images/profiles/owl.jpg',
    'Cyrus Robles': 'assets/images/profiles/cat.jpg',
    'Roben Juanatas': 'assets/images/profiles/dog.jpg',
    'Khloe Balallo': 'assets/images/profiles/owl.jpg',
    'Alyssa Reyes': 'assets/images/profiles/fox.jpg',
    'Marcus Santos': 'assets/images/profiles/bear.jpg',
    'Sofia Mendoza': 'assets/images/profiles/bird.jpg',
    'Liam Cruz': 'assets/images/profiles/panda.jpg',
    'Hannah Villanueva': 'assets/images/profiles/rabbit.jpg',
    'Noah Bautista': 'assets/images/profiles/deer.jpg',
    'Chloe Navarro': 'assets/images/profiles/hamster.jpg',
    'Ethan Ramos': 'assets/images/profiles/cat.jpg',
    'Mia Castillo': 'assets/images/profiles/dog.jpg',
    'Lucas Torres': 'assets/images/profiles/fox.jpg',
    'Zoe Aquino': 'assets/images/profiles/rabbit.jpg',
    'Gabriel Flores': 'assets/images/profiles/bear.jpg',
    'Isabella Morales': 'assets/images/profiles/bird.jpg',
    'Nathaniel Mercado': 'assets/images/profiles/panda.jpg',
    'Camille Garcia': 'assets/images/profiles/deer.jpg',
    'Daniel Soriano': 'assets/images/profiles/hamster.jpg',
  };

  bool _isNetworkImage(String image) {
    return image.startsWith('http://') || image.startsWith('https://');
  }

  Widget _buildProfileImage(String image) {
    if (image.trim().isEmpty) {
      return _imageFallback();
    }

    return Image(
      image: _isNetworkImage(image)
          ? NetworkImage(image)
          : AssetImage(image) as ImageProvider,
      width: 48.w,
      height: 48.w,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _imageFallback();
      },
    );
  }

  Widget _imageFallback() {
    return Container(
      width: 48.w,
      height: 48.w,
      color: FB_PRIMARY.withOpacity(0.15),
      child: const Icon(Icons.person, color: Colors.grey),
    );
  }

  @override
  Widget build(BuildContext context) {
    final image = profileImage ?? _profileImages[name] ?? '';

    return InkWell(
      onTap: onTap,
      child: Container(
        color: isUnread ? FB_LIGHT_PRIMARY.withOpacity(0.15) : Colors.white,
        padding: EdgeInsets.all(15.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 24.r,
              backgroundColor: FB_PRIMARY.withOpacity(0.15),
              child: ClipOval(child: _buildProfileImage(image)),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFont(
                    text: name,
                    fontSize: 18.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  SizedBox(height: 2.h),
                  CustomFont(
                    text: 'Posted: $post',
                    fontSize: 13.sp,
                    color: Colors.black87,
                  ),
                  SizedBox(height: 2.h),
                  CustomFont(
                    text: description,
                    fontSize: 12.sp,
                    color: Colors.black54,
                    fontStyle: FontStyle.italic,
                  ),
                  if (timeAgo != null) ...[
                    SizedBox(height: 4.h),
                    CustomFont(
                      text: timeAgo!,
                      fontSize: 11.sp,
                      color: FB_SECONDARY,
                    ),
                  ],
                ],
              ),
            ),
            Icon(Icons.more_horiz, size: 20.sp, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}
