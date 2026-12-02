import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mobprog/constants.dart';
import 'package:dizon_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.labelPrefix = 'Post: ',
    this.timeAgo = '',
    this.isUnread = false,
    this.avatarImage = '',
    this.leadingIcon,
  });

  final String name;
  final String post;
  final String description;
  final String labelPrefix;
  final String timeAgo;
  final bool isUnread;
  final String avatarImage;
  final IconData? leadingIcon;

  bool _isNetworkUrl(String path) {
    final lower = path.trim().toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  Widget _buildLeadingAvatar() {
    final trimmed = avatarImage.trim();
    if (trimmed.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: appLightPrimary.withValues(alpha: 0.35),
        child: Icon(
          leadingIcon ?? Icons.notifications_active,
          size: ScreenUtil().setSp(18),
          color: appPrimary,
        ),
      );
    }

    if (_isNetworkUrl(trimmed)) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: appLightPrimary.withValues(alpha: 0.35),
        child: ClipOval(
          child: Image.network(
            trimmed,
            width: ScreenUtil().setSp(36),
            height: ScreenUtil().setSp(36),
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                leadingIcon ?? Icons.person,
                size: ScreenUtil().setSp(18),
                color: appDarkPrimary,
              );
            },
          ),
        ),
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setSp(18),
      backgroundColor: appLightPrimary.withValues(alpha: 0.35),
      child: ClipOval(
        child: Image.asset(
          trimmed,
          width: ScreenUtil().setSp(36),
          height: ScreenUtil().setSp(36),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              leadingIcon ?? Icons.person,
              size: ScreenUtil().setSp(18),
              color: appDarkPrimary,
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isUnread ? appLightPrimary.withValues(alpha: 0.14) : Colors.white,
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLeadingAvatar(),
          SizedBox(width: ScreenUtil().setSp(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: '$labelPrefix$post',
                  fontSize: ScreenUtil().setSp(13),
                  color: appDarkPrimary,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: ScreenUtil().setHeight(2)),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey[800]!,
                  fontStyle: FontStyle.italic,
                ),
                if (timeAgo.isNotEmpty) ...[
                  SizedBox(height: ScreenUtil().setHeight(3)),
                  CustomText(
                    text: timeAgo,
                    fontSize: ScreenUtil().setSp(10),
                    color: Colors.grey[600]!,
                  ),
                ],
              ],
            ),
          ),
          Icon(
            Icons.more_horiz,
            color: Colors.grey[700],
            size: ScreenUtil().setSp(18),
          ),
        ],
      ),
    );
  }
}