import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mobprog/constants.dart';
import 'package:dizon_mobprog/screens/detail_screen.dart';
import 'package:dizon_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String? avatarImage;
  final String name;
  final String post;
  final String description;
  final Icon icon;
  final String date;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;

  bool _isNetworkUrl(String path) {
    final lower = path.trim().toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  Widget _buildAvatar() {
    final trimmed = avatarImage?.trim() ?? '';
    if (trimmed.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(25),
        backgroundColor: Colors.grey[200],
        child: icon,
      );
    }

    if (_isNetworkUrl(trimmed)) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(25),
        backgroundColor: Colors.grey[200],
        child: ClipOval(
          child: Image.network(
            trimmed,
            width: ScreenUtil().setSp(50),
            height: ScreenUtil().setSp(50),
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => icon,
          ),
        ),
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setSp(25),
      backgroundColor: Colors.grey[200],
      child: ClipOval(
        child: Image.asset(
          trimmed,
          width: ScreenUtil().setSp(50),
          height: ScreenUtil().setSp(50),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => icon,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          (atProfiles)
              ? debugPrint('Navigating to profile of $name')
              : Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: name,
                      postContent: post,
                      date: date,
                      numOfLikes: numOfLikes,
                      imageUrl: imageUrl,
                      profileImageUrl: avatarImage ?? '',
                    ),
                  ),
                );
        },
        child: Row(
          children: [
            _buildAvatar(),
            SizedBox(width: ScreenUtil().setSp(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: fbDarkPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: fbDarkPrimary,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: fbDarkPrimary,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty) ...[
                    SizedBox(height: ScreenUtil().setHeight(4)),
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}