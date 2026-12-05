import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dizon_mobprog/constants.dart';
import 'package:dizon_mobprog/widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likesCount;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  bool _isNetworkUrl(String path) {
    final lower = path.trim().toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  Widget _buildPostMedia(String path) {
    final trimmed = path.trim();
    if (trimmed.isEmpty) {
      return SizedBox(height: ScreenUtil().setHeight(0));
    }
    if (_isNetworkUrl(trimmed)) {
      return Image.network(
        trimmed,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            SizedBox(height: ScreenUtil().setHeight(0)),
      );
    }
    return Image.asset(
      trimmed,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) =>
          SizedBox(height: ScreenUtil().setHeight(0)),
    );
  }

  Widget _buildAvatar(String path) {
    final trimmed = path.trim();
    if (trimmed.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setWidth(20),
        backgroundColor: Colors.grey[200],
        child: const Icon(Icons.person, color: Colors.black54),
      );
    }
    if (_isNetworkUrl(trimmed)) {
      return CircleAvatar(
        radius: ScreenUtil().setWidth(20),
        backgroundImage: NetworkImage(trimmed),
      );
    }
    return CircleAvatar(
      radius: ScreenUtil().setWidth(20),
      backgroundImage: AssetImage(trimmed),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.userName),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPostMedia(widget.imageUrl),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _buildAvatar(widget.profileImageUrl),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: widget.userName,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CustomText(
                                  text: widget.date,
                                  fontSize: ScreenUtil().setSp(13),
                                  color: Colors.grey,
                                ),
                                SizedBox(width: ScreenUtil().setWidth(3)),
                                Icon(
                                  Icons.public,
                                  color: Colors.grey,
                                  size: ScreenUtil().setSp(18),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Spacer(),
                        const Icon(Icons.more_horiz, color: Colors.grey),
                      ],
                    ),
                    if (widget.postContent.isNotEmpty) ...[
                      SizedBox(height: ScreenUtil().setHeight(12)),
                      CustomText(
                        text: widget.postContent,
                        fontSize: ScreenUtil().setSp(14),
                        color: Colors.black,
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              const Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _likesCount++;
                        });
                      },
                      icon: Icon(
                        Icons.thumb_up_alt_outlined,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: CustomText(
                        text: (_likesCount == 0)
                            ? 'Like'
                            : _likesCount.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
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
                        Icons.share,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(12),
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}