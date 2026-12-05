import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mobprog/widgets/custom_info.dart';

class NotificationItem {
  const NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    required this.timeAgo,
    this.avatarImage,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.isUnread = false,
  });

  final String name;
  final String post;
  final String description;
  final String timeAgo;
  final String? avatarImage;
  final int numOfLikes;
  final String imageUrl;
  final bool isUnread;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<NotificationItem> _notifications = [
    NotificationItem(
      name: 'Kim Ozela',
      post: 'Lab Activity 4A Interactive Widgets update',
      description: 'Liked your post and left a comment',
      timeAgo: '10 mins ago',
      avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Kim',
      numOfLikes: 24,
      imageUrl: 'https://picsum.photos/seed/notif1/800/450',
      isUnread: true,
    ),
    NotificationItem(
      name: 'Benedict Pascua',
      post: 'Shared a new project note',
      description: 'Mentioned you in a discussion thread',
      timeAgo: '1 hour ago',
      avatarImage: 'assets/images/iron_man.jpg',
      numOfLikes: 15,
      imageUrl: '',
      isUnread: true,
    ),
    NotificationItem(
      name: 'System Alert',
      post: 'Profile & feed sync complete',
      description: 'Fallback icon shown when no image is provided',
      timeAgo: 'Yesterday',
      avatarImage: null,
      numOfLikes: 5,
      imageUrl: '',
      isUnread: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInfo(
            name: item.name,
            post: item.post,
            description: item.description,
            date: item.timeAgo,
            avatarImage: item.avatarImage,
            numOfLikes: item.numOfLikes,
            imageUrl: item.imageUrl,
          );
        },
      ),
    );
  }
}