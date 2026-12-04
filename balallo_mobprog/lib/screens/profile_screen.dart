import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          // COVER PHOTO AND PROFILE INFORMATION
          Container(
            width: double.infinity,
            color: Colors.white,
            child: Column(
              children: [
                // COVER PHOTO
                Container(
                  height: 150.h,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF1877F2), Color(0xFF8EBBFA)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.photo_camera,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                ),

                // PROFILE PICTURE
                Transform.translate(
                  offset: Offset(0, -45.h),
                  child: CircleAvatar(
                    radius: 48.r,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 44.r,
                      backgroundImage: const AssetImage(
                        'assets/images/profiles/owl.jpg',
                      ),
                    ),
                  ),
                ),

                // NAME AND BIO
                Transform.translate(
                  offset: Offset(0, -35.h),
                  child: Column(
                    children: [
                      Text(
                        'Khloe Balallo',
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        'IT Student | Creating, learning, and sharing.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey[700],
                        ),
                      ),
                      SizedBox(height: 15.h),

                      // PROFILE STATISTICS
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildStat('10', 'Posts'),
                          SizedBox(width: 30.w),
                          _buildStat('256', 'Followers'),
                          SizedBox(width: 30.w),
                          _buildStat('180', 'Following'),
                        ],
                      ),

                      SizedBox(height: 15.h),

                      // PROFILE BUTTONS
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomButton(
                            text: 'Edit Profile',
                            icon: Icons.edit,
                            onPressed: () {
                              debugPrint('Edit Profile pressed');
                            },
                          ),
                          SizedBox(width: 10.w),
                          CustomButton(
                            text: 'Add Story',
                            icon: Icons.add,
                            backgroundColor: Colors.grey.shade200,
                            textColor: Colors.black,
                            onPressed: () {
                              debugPrint('Add Story pressed');
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // PROFILE TABS
          const TabBar(
            labelColor: Color(0xFF1877F2),
            unselectedLabelColor: Colors.grey,
            indicatorColor: Color(0xFF1877F2),
            tabs: [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),

          // TAB CONTENT
          Expanded(
            child: TabBarView(
              children: [_buildPostsTab(), _buildAboutTab(), _buildPhotosTab()],
            ),
          ),
        ],
      ),
    );
  }

  // PROFILE STATISTICS
  Widget _buildStat(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12.sp, color: Colors.grey[700]),
        ),
      ],
    );
  }

  // POSTS TAB
  Widget _buildPostsTab() {
    return ListView(
      children: const [
        PostCard(
          userName: 'Khloe Balallo',
          postContent: 'Slow mornings, good music, and a little sunshine. 🌷',
          date: 'November 22',
          numOfLikes: 188,
          profileImage: 'assets/images/profiles/owl.jpg',
          postImage: 'assets/images/posts/post3.jpg',
        ),
      ],
    );
  }

  // ABOUT TAB
  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: [
        Text(
          'About Me',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 15.h),
        _buildAboutItem(Icons.school, 'Studying', 'Information Technology'),
        _buildAboutItem(
          Icons.favorite,
          'Interests',
          'Technology, creativity, music, and photography',
        ),
        _buildAboutItem(
          Icons.person,
          'Profile',
          'Creating, learning, and sharing.',
        ),
      ],
    );
  }

  Widget _buildAboutItem(IconData icon, String title, String description) {
    return Padding(
      padding: EdgeInsets.only(bottom: 18.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.grey[700], size: 22.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  description,
                  style: TextStyle(fontSize: 13.sp, color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // PHOTOS TAB USING GRIDVIEW
  Widget _buildPhotosTab() {
    final photos = [
      'assets/images/posts/post1.jpg',
      'assets/images/posts/post2.jpg',
      'assets/images/posts/post3.jpg',
      'assets/images/posts/post4.jpg',
      'assets/images/posts/post5.jpg',
      'assets/images/posts/post6.jpg',
      'assets/images/posts/post7.jpg',
      'assets/images/posts/post8.jpg',
      'assets/images/posts/post9.jpg',
      'assets/images/posts/post10.jpg',
    ];

    return GridView.builder(
      padding: EdgeInsets.all(8.w),
      itemCount: photos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5.w,
        mainAxisSpacing: 5.h,
      ),
      itemBuilder: (context, index) {
        return Image.asset(
          photos[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[200],
              child: const Icon(Icons.broken_image, color: Colors.grey),
            );
          },
        );
      },
    );
  }
}
