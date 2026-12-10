import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/post_card.dart'; // LAB 3A: was newsfeed_card.dart

// The newsfeed: a list of 10 posts.
// LAB 3A, ENHANCEMENT 1: imageUrl and profileImageUrl accept an ASSET
// path, a NETWORK link, or an empty value (a fallback is shown).

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.comments = 0,
    this.shares = 0,
    this.imageUrl, // was imageAsset: now asset OR network
    this.profileImageUrl, // avatar: asset OR network
    this.showPlaceholder = false,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;
  final String? imageUrl;
  final String? profileImageUrl;
  final bool showPlaceholder;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  // Local avatar used by most posts (asset). If the file is missing,
  // the person icon fallback shows.
  static const String _pfp = 'assets/images/pfp.jpeg';

  final List<Post> _posts = [
    // 1: your post. Avatar = your profile picture (asset).
    Post(
      authorName: AppProfile.name,
      date: 'August 10, 1999',
      text: 'Top 1 yearner student :))',
      likes: 6767,
      comments: 120,
      shares: 15,
      profileImageUrl: AppProfile.avatar,
    ),
    // 2: asset image (meme3.jpg).
    Post(
      authorName: 'Daniel Estabillo',
      date: 'January 99, 1834',
      text: 'argh! uhm! ako lang ba yung poging kulot na nakahiga.',
      likes: 13,
      comments: 4,
      shares: 1,
      imageUrl: 'assets/images/meme3.jpg',
      profileImageUrl: _pfp,
    ),
    // 3: asset image (meme.jpg).
    Post(
      authorName: 'Dave Contado',
      date: 'December 1, 2026',
      text: 'Explaining my feelings to my friends be like...',
      likes: 482,
      comments: 37,
      shares: 12,
      imageUrl: 'assets/images/meme.jpg',
      profileImageUrl: _pfp,
    ),
    // 4: asset image + NETWORK avatar.
    Post(
      authorName: 'Jacho Aberin',
      date: 'November 30, 2026',
      text: 'Me after every group chat reply.',
      likes: 733,
      comments: 2,
      shares: 90,
      imageUrl: 'assets/images/meme2.jpg',
      profileImageUrl: 'https://picsum.photos/id/1005/150/150',
    ),
    // 5: NETWORK post image. Offline -> grey placeholder.
    Post(
      authorName: 'Si Charley Lang',
      date: 'November 29, 2026',
      text: 'Finals week survival kit: coffee, playlist, and prayers.',
      likes: 210,
      comments: 18,
      shares: 3,
      imageUrl: 'https://picsum.photos/id/237/600/400',
      profileImageUrl: _pfp,
    ),
    // 6: no image, but a placeholder box is requested.
    Post(
      authorName: 'Daniel Dump',
      date: 'November 28, 2026',
      text: 'Photo dump coming soon. Stay tuned!',
      likes: 95,
      comments: 9,
      shares: 0,
      profileImageUrl: _pfp,
      showPlaceholder: true,
    ),
    // 7-10: text only.
    Post(
      authorName: 'Daniel Kulot Lang',
      date: 'November 27, 2026',
      text: 'Finally got my Flutter app to run without red screens.',
      likes: 305,
      comments: 41,
      shares: 6,
      profileImageUrl: _pfp,
    ),
    Post(
      authorName: 'Daniel Trippings Lang',
      date: 'November 25, 2026',
      text: 'Who else is still awake at 3 AM debugging?',
      likes: 158,
      comments: 22,
      shares: 2,
      profileImageUrl: _pfp,
    ),
    // 9: EMPTY avatar value -> person icon fallback (Enhancement 1).
    Post(
      authorName: 'Ex Ko',
      date: 'November 22, 2026',
      text: 'Reminder to drink water and touch grass.',
      likes: 421,
      comments: 15,
      shares: 28,
      profileImageUrl: '',
    ),
    Post(
      authorName: 'brrtbrrt patapim',
      date: 'November 20, 2026',
      text: 'Lab 3A done. Time to sleep for a week.',
      likes: 77,
      comments: 5,
      shares: 1,
      profileImageUrl: _pfp,
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        // LAB 3A: PostCard uses the portal's parameter names.
        return PostCard(
          userName: post.authorName,
          postContent: post.text,
          numOfLikes: post.likes,
          date: post.date,
          comments: post.comments,
          shares: post.shares,
          imageUrl: post.imageUrl,
          profileImageUrl: post.profileImageUrl,
          showPlaceholder: post.showPlaceholder,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
