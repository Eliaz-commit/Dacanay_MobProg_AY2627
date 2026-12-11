import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';
import 'media_image.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final String? avatarUrl;
  final String? imageUrl;
  final int numOfLikes;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.avatarUrl,
    this.imageUrl,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _isLiked = false;

  int get _numOfLikes => widget.numOfLikes + (_isLiked ? 1 : 0);

  void _setLiked(bool liked) {
    if (mounted) setState(() => _isLiked = liked);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => Navigator.pushNamed(
          context,
          DetailScreen.routeName,
          arguments: DetailScreenArguments(
            userName: widget.userName,
            postContent: widget.postContent,
            date: widget.date,
            numOfLikes: widget.numOfLikes,
            imageUrl: widget.imageUrl,
            profileImageUrl: widget.avatarUrl,
            initiallyLiked: _isLiked,
            onLikeChanged: _setLiked,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile and username
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _avatar(20.r),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Column(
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
                            Flexible(
                              child: CustomText(
                                text: widget.date,
                                fontSize: ScreenUtil().setSp(12),
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: ScreenUtil().setSp(15),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.more_horiz),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              // Post content
              CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              // Optional post image
              if (widget.imageUrl != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: MediaImage(source: widget.imageUrl),
                  ),
                ),
                SizedBox(height: ScreenUtil().setHeight(5)),
              ],

              // Like, Comment, and Share buttons
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      toggled: _isLiked,
                      child: Tooltip(
                        message: _isLiked ? 'Unlike post' : 'Like post',
                        child: _PostActionButton(
                          onPressed: () => _setLiked(!_isLiked),
                          icon: _isLiked
                              ? Icons.thumb_up
                              : Icons.thumb_up_outlined,
                          label: _numOfLikes.toString(),
                          selected: _isLiked,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: _PostActionButton(
                      onPressed: () {},
                      icon: Icons.comment,
                      label: 'Comment',
                    ),
                  ),
                  Expanded(
                    child: _PostActionButton(
                      onPressed: () {},
                      icon: Icons.redo,
                      label: 'Share',
                    ),
                  ),
                ],
              ),

              // Comment field without profile avatar
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtil().setSp(10),
                      ),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(32),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.all(
                          Radius.circular(ScreenUtil().setSp(16)),
                        ),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              // View comments
              CustomText(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatar(double radius) {
    final initial = widget.userName.trim().isEmpty
        ? '?'
        : widget.userName.trim()[0].toUpperCase();
    return CircleAvatar(
      radius: radius,
      backgroundColor: FB_LIGHT_PRIMARY,
      child: ClipOval(
        child: SizedBox.expand(
          child: MediaImage(
            source: widget.avatarUrl,
            fallbackIcon: Icons.person,
            fallbackLabel: initial,
          ),
        ),
      ),
    );
  }
}

class _PostActionButton extends StatelessWidget {
  const _PostActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 2.w),
        backgroundColor: selected ? FB_LIGHT_PRIMARY : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: FB_DARK_PRIMARY, size: 20.sp),
          SizedBox(width: 4.w),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: CustomText(
                text: label,
                fontSize: 12.sp,
                color: FB_DARK_PRIMARY,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
