import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';
import 'media_image.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
    this.postPrefix = 'Posted: ',
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final IconData? icon;
  final String postPrefix;

  @override
  Widget build(BuildContext context) {
    return Container(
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
                      fallbackLabel: name.trim().isEmpty
                          ? null
                          : name.trim()[0].toUpperCase(),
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
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
