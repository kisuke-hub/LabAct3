import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'app_image.dart';
import 'custom_text.dart';

// LAB 3A: this file was newsfeed_card.dart. NewsFeedCard was renamed to
// PostCard. It is reused in TWO places (Enhancement 3):
//   - the Newsfeed screen (posts from everyone)
//   - the Profile screen, Posts tab (wall posts)
//
// ENHANCEMENT 1: imageUrl and profileImageUrl accept an ASSET path or
// a NETWORK link, and show a fallback when the value is empty.

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.comments = 0,
    this.shares = 0,
    this.imageUrl,
    this.profileImageUrl,
    this.showPlaceholder = false,
    this.onLike,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final int comments;
  final int shares;
  final String? imageUrl; // post picture: asset, network, or empty
  final String? profileImageUrl; // avatar: asset, network, or empty
  final bool showPlaceholder; // grey box when there is no picture
  final VoidCallback? onLike; // optional, so the card can be reused

  // True only when a non-empty image value was given.
  bool get _hasImage => imageUrl != null && imageUrl!.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar, name, and date.
            Row(
              children: [
                // Asset OR network avatar; empty -> person icon.
                AppAvatar(source: profileImageUrl, radius: 20.r),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: userName, fontWeight: FontWeight.bold),
                    CustomText(
                      text: date,
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            // Post text.
            CustomText(text: postContent),
            SizedBox(height: 10.h),
            // Post picture. If the image can't load, the grey
            // placeholder shows. No image and no placeholder -> nothing.
            if (_hasImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: AppImage(
                  source: imageUrl,
                  width: double.infinity,
                  height: 200.h,
                  fallback: const _ImagePlaceholder(),
                ),
              )
            else if (showPlaceholder)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: const _ImagePlaceholder(),
              ),
            SizedBox(height: 10.h),
            // Likes, comments, and shares.
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$numOfLikes'),
                const Spacer(),
                CustomText(
                  text: '$comments Comments   $shares Shares',
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ],
            ),
            const Divider(),
            // Like, Comment, and Share buttons.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(
                  icon: Icons.thumb_up_outlined,
                  label: 'Like',
                  onTap: onLike,
                ),
                const _ActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                ),
                const _ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                ),
              ],
            ),
            SizedBox(height: 8.h),
            // Write a comment field.
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Grey box used when a post has no picture (or it failed to load).
class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200.h,
      color: AppColors.lightGrey,
      alignment: Alignment.center,
      child: const Icon(Icons.image_outlined, color: AppColors.grey, size: 48),
    );
  }
}

// A small like, comment, or share button.
class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.label, this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: AppColors.grey, size: 20),
          SizedBox(width: 6.w),
          CustomText(text: label, color: AppColors.grey),
        ],
      ),
    );
  }
}
