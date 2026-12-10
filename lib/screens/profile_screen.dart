import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
import 'newsfeed_screen.dart' show Post; // reuse the Post data class

// LAB 3A (NEW FILE): the Profile screen.
// Cover photo + profile picture, name, followers/following,
// Follow/Message buttons, and 3 tabs: Posts, About, Photos.

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  bool _isFollowing = false;

  // ENHANCEMENT 3: wall posts. They are shown with the SAME PostCard
  // widget the newsfeed uses (the formerly known newsfeed_card).
  final List<Post> _wallPosts = [
    Post(
      authorName: AppProfile.name,
      date: 'December 10, 2026',
      text: 'New profile picture, who dis?',
      likes: 120,
      comments: 14,
      shares: 2,
      imageUrl: AppProfile.avatar, // asset image
      profileImageUrl: AppProfile.avatar,
    ),
    Post(
      authorName: AppProfile.name,
      date: 'December 8, 2026',
      text: 'Testing a network image in PostCard.',
      likes: 64,
      comments: 5,
      shares: 1,
      imageUrl: 'https://picsum.photos/id/237/600/400', // network image
      profileImageUrl: AppProfile.avatar,
    ),
    Post(
      authorName: AppProfile.name,
      date: 'December 5, 2026',
      text: 'When you go for a 20 minute nap and wake up 7 hours later.',
      likes: 310,
      comments: 22,
      shares: 9,
      imageUrl: 'assets/images/meme3.jpg',
      profileImageUrl: AppProfile.avatar,
    ),
    Post(
      authorName: AppProfile.name,
      date: 'August 10, 1999',
      text: 'Top 1 yearner student :))',
      likes: 6767,
      comments: 120,
      shares: 15,
      profileImageUrl: AppProfile.avatar, // text-only post
    ),
  ];

  // ENHANCEMENT 5: pictures for the Photos tab (assets + network).
  // An empty or broken value shows a grey box instead of crashing.
  final List<String> _photos = const [
    AppProfile.avatar,
    'assets/images/meme.jpg',
    'assets/images/meme2.jpg',
    'assets/images/meme3.jpg',
    'https://picsum.photos/id/1025/400/400',
    'https://picsum.photos/id/1074/400/400',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            SizedBox(height: 55.h), // room for the picture that overlaps
            _nameAndStats(),
            SizedBox(height: 10.h),
            TabBar(
              controller: _tabController,
              indicatorColor: AppColors.facebookBlue,
              labelColor: AppColors.black,
              unselectedLabelColor: AppColors.grey,
              tabs: const [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
            // Rebuild only the tab content when the selected tab changes.
            // (Used instead of a TabBarView with a fixed 2000 height, so
            // the page is exactly as tall as its content.)
            ListenableBuilder(
              listenable: _tabController,
              builder: (context, _) {
                switch (_tabController.index) {
                  case 0:
                    return _posts();
                  case 1:
                    return _about();
                  default:
                    return _photosTab();
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  // Cover photo with the round profile picture overlapping its bottom.
  Widget _header() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Cover (network). Empty/failed -> plain colored box.
        AppImage(
          source: AppProfile.cover,
          width: double.infinity,
          height: 200.h,
          fallback: Container(
            width: double.infinity,
            height: 200.h,
            color: AppColors.facebookBlue.withValues(alpha: 0.35),
          ),
        ),
        Positioned(
          bottom: -50.h,
          left: 20.w,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // White ring around the profile picture.
              Container(
                padding: EdgeInsets.all(3.w),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
                // ENHANCEMENT 1: your picture; asset or network works.
                // alignment moves the crop up so your face stays inside.
                child: AppAvatar(
                  source: AppProfile.avatar,
                  radius: 50.r,
                  alignment: const Alignment(0, -0.4),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 15.r,
                  backgroundColor: AppColors.lightGrey,
                  child: Icon(
                    Icons.camera_alt,
                    size: 16.sp,
                    color: AppColors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Name, followers/following, and the two buttons.
  Widget _nameAndStats() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ENHANCEMENT 1: your name (from constants.dart).
          const CustomText(
            text: AppProfile.name,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          SizedBox(height: 5.h),
          // ENHANCEMENT 2: your followers and following numbers.
          Row(
            children: [
              const CustomText(
                text: AppProfile.followers,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(width: 5.w),
              const CustomText(text: 'followers', color: AppColors.grey),
              SizedBox(width: 5.w),
              Icon(Icons.circle, size: 5.sp, color: AppColors.grey),
              SizedBox(width: 5.w),
              const CustomText(
                text: AppProfile.following,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(width: 5.w),
              const CustomText(text: 'following', color: AppColors.grey),
            ],
          ),
          SizedBox(height: 10.h),
          // CustomButton (new widget) used twice with different types.
          Row(
            children: [
              CustomButton(
                buttonName: _isFollowing ? 'Following' : 'Follow',
                onPressed: () => setState(() => _isFollowing = !_isFollowing),
              ),
              SizedBox(width: 10.w),
              CustomButton(
                buttonName: 'Message',
                buttonType: 'outlined',
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  // POSTS TAB (Enhancement 3): PostCard reused for the wall.
  Widget _posts() {
    return Column(
      children: [
        for (int i = 0; i < _wallPosts.length; i++)
          PostCard(
            userName: _wallPosts[i].authorName,
            postContent: _wallPosts[i].text,
            numOfLikes: _wallPosts[i].likes,
            date: _wallPosts[i].date,
            comments: _wallPosts[i].comments,
            shares: _wallPosts[i].shares,
            imageUrl: _wallPosts[i].imageUrl,
            profileImageUrl: _wallPosts[i].profileImageUrl,
            onLike: () => setState(() => _wallPosts[i].likes += 1),
          ),
      ],
    );
  }

  // ABOUT TAB (Enhancement 4): CustomInformation rows about you.
  // TODO: replace these sample details with your own (or your Facebook).
  Widget _about() {
    Widget icon(IconData data) =>
        Icon(data, size: 35.sp, color: AppColors.facebookBlue);

    return Column(
      children: [
        CustomInformation(
          name: 'Studies',
          post: 'National University',
          description: 'BSIT - Mobile Programming',
          icon: icon(Icons.school),
          postPrefix: '', // plain line, no "Posted:"
          showMenu: false,
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Lives in',
          post: 'Manila, Philippines',
          description: 'Current city',
          icon: icon(Icons.home),
          postPrefix: '',
          showMenu: false,
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Interests',
          post: 'Memes and mobile apps',
          description: 'Flutter, Dart, and late-night debugging',
          icon: icon(Icons.favorite),
          postPrefix: '',
          showMenu: false,
        ),
        const Divider(height: 1),
        CustomInformation(
          name: 'Joined',
          post: AppStrings.appName,
          description: 'December 2026',
          icon: icon(Icons.calendar_month),
          postPrefix: '',
          showMenu: false,
        ),
      ],
    );
  }

  // PHOTOS TAB (Enhancement 5): GridView.count with 2 columns.
  Widget _photosTab() {
    return GridView.count(
      primary: false, // the page already scrolls (SingleChildScrollView)
      shrinkWrap: true, // grid is only as tall as its tiles
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(10.w),
      crossAxisCount: 2,
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.w,
      children: [
        for (final photo in _photos)
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: AppImage(source: photo),
          ),
      ],
    );
  }
}
