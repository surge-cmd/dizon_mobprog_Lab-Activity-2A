import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mobprog/constants.dart';
import 'package:dizon_mobprog/screens/detail_screen.dart';
import 'package:dizon_mobprog/widgets/custom_text.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    this.imagePath = '',
    this.avatarImage = '',
    this.showImagePlaceholder = false,
    this.atProfiles = false,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String imagePath;
  final String avatarImage;
  final bool showImagePlaceholder;
  final bool atProfiles;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  bool _isNetworkUrl(String path) {
    final lower = path.trim().toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  Widget _buildAvatar() {
    final trimmed = widget.avatarImage.trim();
    if (trimmed.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: Colors.grey[200],
        child: Icon(
          Icons.person,
          size: ScreenUtil().setSp(18),
          color: Colors.black54,
        ),
      );
    }

    if (_isNetworkUrl(trimmed)) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(18),
        backgroundColor: Colors.grey[200],
        child: ClipOval(
          child: Image.network(
            trimmed,
            width: ScreenUtil().setSp(36),
            height: ScreenUtil().setSp(36),
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.person,
                size: ScreenUtil().setSp(18),
                color: Colors.black54,
              );
            },
          ),
        ),
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setSp(18),
      backgroundColor: Colors.grey[200],
      child: ClipOval(
        child: Image.asset(
          trimmed,
          width: ScreenUtil().setSp(36),
          height: ScreenUtil().setSp(36),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              Icons.person,
              size: ScreenUtil().setSp(18),
              color: Colors.black54,
            );
          },
        ),
      ),
    );
  }

  Widget _buildPostMedia() {
    final trimmed = widget.imagePath.trim();
    if (trimmed.isEmpty) {
      return Container(
        height: ScreenUtil().setHeight(200),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
        ),
        child: Icon(
          Icons.image_outlined,
          size: ScreenUtil().setSp(40),
          color: Colors.grey[500],
        ),
      );
    }

    if (_isNetworkUrl(trimmed)) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
        child: Image.network(
          trimmed,
          width: double.infinity,
          height: ScreenUtil().setHeight(220),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: ScreenUtil().setHeight(200),
              width: double.infinity,
              color: Colors.grey[200],
              child: const Icon(Icons.broken_image_outlined),
            );
          },
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
      child: Image.asset(
        trimmed,
        width: double.infinity,
        height: ScreenUtil().setHeight(220),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: ScreenUtil().setHeight(200),
            width: double.infinity,
            color: Colors.grey[200],
            child: const Icon(Icons.broken_image_outlined),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shouldRenderMedia = widget.hasImage || widget.showImagePlaceholder;

    return Card(
      color: Colors.white,
      elevation: 1,
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(10),
        vertical: ScreenUtil().setHeight(6),
      ),
      child: InkWell(
        onTap: () {
          (widget.atProfiles)
              ? debugPrint('Navigating to profile of ${widget.userName}')
              : Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      userName: widget.userName,
                      postContent: widget.postContent,
                      date: widget.date,
                      numOfLikes: _likes,
                      imageUrl: widget.hasImage ? widget.imagePath : '',
                      profileImageUrl: widget.avatarImage,
                    ),
                  ),
                );
        },
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildAvatar(),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(11),
                              color: Colors.grey[600]!,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(4)),
                            Icon(
                              Icons.public,
                              size: ScreenUtil().setSp(12),
                              color: Colors.grey[600],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.more_horiz, color: Colors.grey[700]),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black87,
              ),
              if (shouldRenderMedia) ...[
                SizedBox(height: ScreenUtil().setHeight(10)),
                _buildPostMedia(),
              ],
              SizedBox(height: ScreenUtil().setHeight(8)),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _isLiked = !_isLiked;
                        _likes += _isLiked ? 1 : -1;
                      });
                    },
                    icon: Icon(
                      _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                      size: ScreenUtil().setSp(18),
                      color: fbDarkPrimary,
                    ),
                    label: CustomText(
                      text: _likes == 0 ? 'Like' : _likes.toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.comment_outlined,
                      size: ScreenUtil().setSp(18),
                      color: fbDarkPrimary,
                    ),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.share_outlined,
                      size: ScreenUtil().setSp(18),
                      color: fbDarkPrimary,
                    ),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}