import 'package:flutter/material.dart';
import 'package:dizon_mobprog/widgets/post_card.dart';

class PostItem {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final bool showImagePlaceholder;
  final String? imagePath;
  final String? avatarImage;

  const PostItem({
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    this.showImagePlaceholder = false,
    this.imagePath = 'assets/images/iron_man.jpg',
    this.avatarImage,
  });
}

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const List<PostItem> _posts = [
    PostItem(
      userName: 'Steve Rogers',
      postContent: 'I can do this all day! #AvengersAssemble',
      date: '2 hours ago',
      numOfLikes: 10,
      hasImage: false,
      showImagePlaceholder: false,
      avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Steve',
    ),
    PostItem(
      userName: 'Tony Stark',
      postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
      date: 'December 1, 2023',
      numOfLikes: 3000,
      hasImage: true,
      showImagePlaceholder: false,
      imagePath: 'assets/images/iron_man.jpg',
      avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Tony',
    ),
    PostItem(
      userName: 'Evan Dizon',
      postContent: 'Random STuff. #MobileProg',
      date: 'November 25, 2026',
      numOfLikes: 48,
      hasImage: false,
      showImagePlaceholder: false,
      avatarImage: '',
    ),
    PostItem(
      userName: 'Kim Hailey Ozela',
      postContent: 'Miss ko na siya! #aray',
      date: 'November 24, 2026',
      numOfLikes: 124,
      hasImage: false,
      showImagePlaceholder: true,
      avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Kim',
    ),
    PostItem(
      userName: 'Benedict Pascua',
      postContent: 'I wuv pwogwamming. #DevLog',
      date: 'November 23, 2026',
      numOfLikes: 67,
      hasImage: false,
      showImagePlaceholder: false,
      avatarImage: '',
    ),
    PostItem(
      userName: 'Bruce Banner',
      postContent: 'Lab notes updated with fresh benchmark numbers. #Science',
      date: 'November 22, 2026',
      numOfLikes: 215,
      hasImage: false,
      showImagePlaceholder: true,
      avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Bruce',
    ),
    PostItem(
      userName: 'Natasha Romanoff',
      postContent: 'Quiet evening check-in before tomorrow\'s briefing. #Update',
      date: 'November 21, 2026',
      numOfLikes: 389,
      hasImage: false,
      showImagePlaceholder: false,
      avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Natasha',
    ),
    PostItem(
      userName: 'Peter Parker',
      postContent: 'Campus commute snapshots and study notes. #StudentLife',
      date: 'November 20, 2026',
      numOfLikes: 512,
      hasImage: false,
      showImagePlaceholder: true,
      avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Peter',
    ),
    PostItem(
      userName: 'Wanda Maximoff',
      postContent: 'Calm focus and steady progress this week. #Mindset',
      date: 'November 19, 2026',
      numOfLikes: 294,
      hasImage: false,
      showImagePlaceholder: false,
      avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Wanda',
    ),
    PostItem(
      userName: 'Sam Wilson',
      postContent: 'Morning run and readiness check complete. #OnYourLeft',
      date: 'November 18, 2026',
      numOfLikes: 176,
      hasImage: false,
      showImagePlaceholder: false,
      avatarImage: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final item = _posts[index];
        return PostCard(
          userName: item.userName,
          postContent: item.postContent,
          date: item.date,
          numOfLikes: item.numOfLikes,
          hasImage: item.hasImage,
          showImagePlaceholder: item.showImagePlaceholder,
          imagePath: item.imagePath,
          avatarImage: item.avatarImage,
        );
      },
    );
  }
}