import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';
import 'media_image.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
    this.postPrefix = 'Posted: ',
    this.date = '',
    this.numOfLikes = 0,
    this.postImageUrl,
    this.atProfile = false,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final IconData? icon;
  final String postPrefix;
  final String date;
  final int numOfLikes;
  final String? postImageUrl;
  final bool atProfile;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: atProfile
          ? null
          : () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: description,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: postImageUrl,
                  profileImageUrl: imageUrl,
                ),
              ),
            ),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            SizedBox(
              width: 50.w,
              height: 50.w,
              child: ClipOval(
                child: imageUrl == null && icon != null
                    ? Icon(icon, color: FB_DARK_PRIMARY)
                    : MediaImage(
                        source: imageUrl,
                        fallbackIcon: icon ?? Icons.person,
                      ),
              ),
            ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            // Expanded keeps long text from pushing the menu icon off screen.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: '$postPrefix$post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty) ...[
                    SizedBox(height: 5.h),
                    CustomText(text: date, fontSize: 12.sp, color: Colors.grey),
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
