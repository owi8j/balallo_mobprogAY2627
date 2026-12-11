import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_font.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String profileImage;
  final String? postImage;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.profileImage,
    this.postImage,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _numOfLikes;

  @override
  void initState() {
    super.initState();
    _numOfLikes = widget.numOfLikes;
  }

  ImageProvider? _imageProvider(String? path) {
    if (path == null || path.trim().isEmpty) return null;
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = _imageProvider(widget.profileImage);
    final postProvider = _imageProvider(widget.postImage);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: CustomFont(
          text: widget.userName,
          fontSize: 17.sp,
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (postProvider != null)
              Image(
                image: postProvider,
                width: double.infinity,
                height: 250.h,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _postPlaceholder(),
              )
            else
              _postPlaceholder(),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 10.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 19.r,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: profileProvider,
                    child: profileProvider == null
                        ? const Icon(Icons.person, color: Colors.grey)
                        : null,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: widget.userName,
                          fontSize: 14.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomFont(
                              text: widget.date,
                              fontSize: 11.sp,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 4.w),
                            Icon(Icons.public, size: 12.sp, color: Colors.grey),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.more_horiz, size: 22.sp, color: Colors.black87),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomFont(
                text: widget.postContent,
                fontSize: 13.sp,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 18.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Row(
                children: [
                  Icon(Icons.thumb_up, color: FB_DARK_PRIMARY, size: 17.sp),
                  SizedBox(width: 6.w),
                  CustomFont(
                    text: _numOfLikes.toString(),
                    fontSize: 12.sp,
                    color: FB_DARK_PRIMARY,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Divider(height: 1, color: Colors.grey.shade300),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 2.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () => setState(() => _numOfLikes++),
                    icon: Icon(Icons.thumb_up, color: FB_DARK_PRIMARY, size: 18.sp),
                    label: CustomFont(
                      text: 'Like',
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.comment, color: FB_DARK_PRIMARY, size: 18.sp),
                    label: CustomFont(
                      text: 'Comment',
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.share, color: FB_DARK_PRIMARY, size: 18.sp),
                    label: CustomFont(
                      text: 'Share',
                      fontSize: 12.sp,
                      color: FB_DARK_PRIMARY,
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

  Widget _postPlaceholder() => Container(
        width: double.infinity,
        height: 250.h,
        color: Colors.grey.shade200,
        child: const Icon(Icons.image, color: Colors.grey, size: 42),
      );
}
