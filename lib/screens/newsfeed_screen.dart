import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mobprog/widgets/post_card.dart';

class PostItem {
  const PostItem({
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    this.imagePath,
    this.avatarImage,
    this.showImagePlaceholder = false,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imagePath;
  final String? avatarImage;
  final bool showImagePlaceholder;
}

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const List<PostItem> _posts = [
    PostItem(
      userName: 'Evan Dizon',
      postContent: 'Testing our Facebook modular layout and list widgets. #MobileProg',
      date: 'November 25, 2026',
      numOfLikes: 48,
      hasImage: false,
      showImagePlaceholder: false,
      avatarImage: '',
    ),
    PostItem(
      userName: 'Evan Dizon',
      postContent: 'Reusing PostCard across screens with detail view navigation.',
      date: 'Today at 10:30 AM',
      numOfLikes: 120,
      hasImage: true,
      imagePath: 'assets/images/iron_man.jpg',
      avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Evan',
    ),
    PostItem(
      userName: 'Benedict Pascua',
      postContent: 'Checking out the new interactive detail screen and like counter.',
      date: 'Yesterday at 5:15 PM',
      numOfLikes: 32,
      hasImage: false,
      showImagePlaceholder: true,
      imagePath: 'https://picsum.photos/seed/newsfeed_post/800/450',
      avatarImage: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[100],
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(8)),
        itemCount: _posts.length,
        itemBuilder: (context, index) {
          final item = _posts[index];
          return PostCard(
            userName: item.userName,
            postContent: item.postContent,
            date: item.date,
            numOfLikes: item.numOfLikes,
            hasImage: item.hasImage,
            imagePath: item.imagePath ?? '',
            avatarImage: item.avatarImage ?? '',
            showImagePlaceholder: item.showImagePlaceholder,
          );
        },
      ),
    );
  }
}