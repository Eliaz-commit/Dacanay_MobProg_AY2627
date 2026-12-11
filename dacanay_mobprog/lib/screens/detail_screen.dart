import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_text.dart';
import '../widgets/media_image.dart';

/// The post data passed through the named detail route.
class DetailScreenArguments {
  const DetailScreenArguments({
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl,
    this.profileImageUrl,
    this.initiallyLiked = false,
    this.onLikeChanged,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? profileImageUrl;
  final bool initiallyLiked;
  final ValueChanged<bool>? onLikeChanged;
}

class DetailScreen extends StatefulWidget {
  // Unnamed constructor used by notification navigation.
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl,
    this.profileImageUrl,
    this.initiallyLiked = false,
    this.onLikeChanged,
  });

  // Named constructor used by the registered /detail route.
  DetailScreen.fromArguments(DetailScreenArguments arguments, {Key? key})
    : this(
        key: key,
        userName: arguments.userName,
        postContent: arguments.postContent,
        date: arguments.date,
        numOfLikes: arguments.numOfLikes,
        imageUrl: arguments.imageUrl,
        profileImageUrl: arguments.profileImageUrl,
        initiallyLiked: arguments.initiallyLiked,
        onLikeChanged: arguments.onLikeChanged,
      );

  static const routeName = '/detail';

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? profileImageUrl;
  final bool initiallyLiked;
  final ValueChanged<bool>? onLikeChanged;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late bool _isLiked;

  int get _numOfLikes => widget.numOfLikes + (_isLiked ? 1 : 0);

  @override
  void initState() {
    super.initState();
    _isLiked = widget.initiallyLiked;
  }

  void _toggleLike() {
    setState(() => _isLiked = !_isLiked);
    widget.onLikeChanged?.call(_isLiked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.imageUrl?.trim().isNotEmpty ?? false)
                AspectRatio(
                  aspectRatio: 3 / 2,
                  child: MediaImage(source: widget.imageUrl),
                ),
              Padding(
                padding: EdgeInsets.all(20.w),
                child: Row(
                  children: [
                    SizedBox(
                      width: 50.w,
                      height: 50.w,
                      child: ClipOval(
                        child: MediaImage(
                          source: widget.profileImageUrl,
                          fallbackIcon: Icons.person,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: 20.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: CustomText(
                                  text: widget.date,
                                  fontSize: 15.sp,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(width: 3.w),
                              Icon(
                                Icons.public,
                                size: 18.sp,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: CustomText(
                  text: widget.postContent,
                  fontSize: 18.sp,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 30.h),
              const Divider(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  children: [
                    Expanded(
                      child: Semantics(
                        toggled: _isLiked,
                        child: Tooltip(
                          message: _isLiked ? 'Unlike post' : 'Like post',
                          child: TextButton.icon(
                            onPressed: _toggleLike,
                            style: TextButton.styleFrom(
                              backgroundColor: _isLiked
                                  ? Theme.of(context)
                                        .colorScheme
                                        .primaryContainer
                                  : null,
                            ),
                            icon: Icon(
                              _isLiked
                                  ? Icons.thumb_up
                                  : Icons.thumb_up_outlined,
                            ),
                            label: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                _numOfLikes == 0 ? 'Like' : '$_numOfLikes',
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.comment),
                        label: const FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text('Comment'),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.redo),
                        label: const FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text('Share'),
                        ),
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
