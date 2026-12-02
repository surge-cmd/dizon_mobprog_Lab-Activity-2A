import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mobprog/constants.dart';
import 'package:dizon_mobprog/widgets/custom_text.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final bool showImagePlaceholder;
  final String? imagePath;
  final String? avatarPath;
  final String? avatarImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.showImagePlaceholder = false,
    this.imagePath = 'assets/images/iron_man.jpg',
    this.avatarPath,
    this.avatarImage,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likeCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
    });
  }

  bool _isNetworkUrl(String value) {
    final lower = value.trim().toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  Widget _buildAvatar({required double radius}) {
    final source = (widget.avatarImage ?? widget.avatarPath ?? '').trim();

    if (source.isEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: appLightPrimary.withValues(alpha: 0.35),
        child: Icon(
          Icons.person,
          size: radius * 1.15,
          color: appDarkPrimary,
        ),
      );
    }

    if (_isNetworkUrl(source)) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: appLightPrimary.withValues(alpha: 0.35),
        child: ClipOval(
          child: Image.network(
            source,
            width: radius * 2,
            height: radius * 2,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.person,
                size: radius * 1.15,
                color: appDarkPrimary,
              );
            },
          ),
        ),
      );
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: appLightPrimary.withValues(alpha: 0.35),
      child: ClipOval(
        child: Image.asset(
          source,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              Icons.person,
              size: radius * 1.15,
              color: appDarkPrimary,
            );
          },
        ),
      ),
    );
  }

  Widget _buildPostImage() {
    if (!widget.hasImage && !widget.showImagePlaceholder) {
      return const SizedBox.shrink();
    }

    if (widget.showImagePlaceholder) {
      return Padding(
        padding: EdgeInsets.only(
          top: ScreenUtil().setHeight(6),
          bottom: ScreenUtil().setHeight(6),
        ),
        child: Container(
          width: double.infinity,
          height: ScreenUtil().setHeight(180),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            border: Border.all(color: Colors.grey[400]!),
            borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
          ),
          child: CustomPaint(
            painter: _CrossPlaceholderPainter(color: Colors.grey[400]!),
            child: Center(
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(10),
                  vertical: ScreenUtil().setHeight(4),
                ),
                color: Colors.white.withValues(alpha: 0.9),
                child: CustomText(
                  text: 'Media Placeholder',
                  fontSize: ScreenUtil().setSp(11),
                  color: Colors.grey[700]!,
                ),
              ),
            ),
          ),
        ),
      );
    }

    final imgSource = (widget.imagePath ?? '').trim();
    if (imgSource.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(
        top: ScreenUtil().setHeight(6),
        bottom: ScreenUtil().setHeight(6),
      ),
      child: _isNetworkUrl(imgSource)
          ? Image.network(
              imgSource,
              width: double.infinity,
              height: ScreenUtil().setHeight(210),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: ScreenUtil().setHeight(210),
                  color: Colors.grey[200],
                  alignment: Alignment.center,
                  child: CustomText(
                    text: 'Image unavailable',
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.grey[700]!,
                  ),
                );
              },
            )
          : Image.asset(
              imgSource,
              width: double.infinity,
              height: ScreenUtil().setHeight(210),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: ScreenUtil().setHeight(210),
                  color: Colors.grey[200],
                  alignment: Alignment.center,
                  child: CustomText(
                    text: 'Add image at $imgSource',
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.grey[700]!,
                  ),
                );
              },
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pad = ScreenUtil().setSp(10);

    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(8),
        vertical: ScreenUtil().setHeight(5),
      ),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(6)),
      ),
      child: Padding(
        padding: EdgeInsets.all(pad),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildAvatar(radius: ScreenUtil().setSp(15)),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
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
                const Spacer(),
                Icon(
                  Icons.more_horiz,
                  size: ScreenUtil().setSp(18),
                  color: Colors.grey[700],
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            CustomText(
              text: widget.postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black87,
            ),
            _buildPostImage(),
            SizedBox(height: ScreenUtil().setHeight(8)),
            Row(
              children: [
                Icon(
                  Icons.thumb_up,
                  size: ScreenUtil().setSp(13),
                  color: appPrimary,
                ),
                SizedBox(width: ScreenUtil().setWidth(5)),
                CustomText(
                  text: '$_likeCount',
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey[700]!,
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(4)),
            Divider(height: ScreenUtil().setHeight(10), color: Colors.grey[300]),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: _toggleLike,
                  style: TextButton.styleFrom(
                    foregroundColor: _isLiked ? appPrimary : Colors.grey[700],
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(8),
                    ),
                  ),
                  icon: Icon(
                    Icons.thumb_up_alt_outlined,
                    size: ScreenUtil().setSp(15),
                    color: _isLiked ? appPrimary : Colors.grey[700],
                  ),
                  label: CustomText(
                    text: 'Like',
                    fontSize: ScreenUtil().setSp(12),
                    color: _isLiked ? appPrimary : Colors.grey[700]!,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.grey[700],
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(8),
                    ),
                  ),
                  icon: Icon(
                    Icons.chat_bubble_outline,
                    size: ScreenUtil().setSp(15),
                    color: Colors.grey[700],
                  ),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey[700]!,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.grey[700],
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(8),
                    ),
                  ),
                  icon: Icon(
                    Icons.redo,
                    size: ScreenUtil().setSp(16),
                    color: Colors.grey[700],
                  ),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey[700]!,
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(4)),
            Row(
              children: [
                _buildAvatar(radius: ScreenUtil().setSp(13)),
                SizedBox(width: ScreenUtil().setWidth(8)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(12),
                      vertical: ScreenUtil().setHeight(6),
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(ScreenUtil().setSp(16)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomText(
                            text: 'Write a comment...',
                            fontSize: ScreenUtil().setSp(11),
                            color: Colors.grey[600]!,
                          ),
                        ),
                        Icon(
                          Icons.sentiment_satisfied_alt_outlined,
                          size: ScreenUtil().setSp(14),
                          color: Colors.grey[600],
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        Icon(
                          Icons.camera_alt_outlined,
                          size: ScreenUtil().setSp(14),
                          color: Colors.grey[600],
                        ),
                        SizedBox(width: ScreenUtil().setWidth(6)),
                        Icon(
                          Icons.gif_box_outlined,
                          size: ScreenUtil().setSp(14),
                          color: Colors.grey[600],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            CustomText(
              text: 'View all comments',
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}

class _CrossPlaceholderPainter extends CustomPainter {
  final Color color;

  _CrossPlaceholderPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2;
    canvas.drawLine(Offset.zero, Offset(size.width, size.height), paint);
    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant _CrossPlaceholderPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}