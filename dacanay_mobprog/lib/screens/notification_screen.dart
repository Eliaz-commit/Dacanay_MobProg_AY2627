import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const int _notificationCount = 20;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      // ListView.separated only builds the rows that are on screen, so the
      // list can scroll instead of overflowing like a Column would.
      child: ListView.separated(
        itemCount: _notificationCount,
        itemBuilder: (context, index) {
          final number = index + 1;
          return CustomInformation(
            name: 'Test',
            post: 'Post $number',
            description: 'Description $number',
            date: 'December $number',
            numOfLikes: number * 10,
            postImageUrl: index.isEven ? 'assets/images/DONKEY.png' : null,
            imageUrl: switch (index % 3) {
              0 => 'assets/images/DONKEY.png',
              1 => 'https://i.pravatar.cc/150?img=${index + 1}',
              _ => '',
            },
          );
        },
        separatorBuilder: (context, index) => const Divider(height: 1),
      ),
    );
  }
}
