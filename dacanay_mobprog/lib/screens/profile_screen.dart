import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/media_image.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _name = 'Elijah Ashby Dacanay';
  static const _photos = [
    'assets/images/DONKEY.png',
    'assets/images/spongebob_huss.png',
    'assets/images/almost.png',
    'assets/images/reaction_pair.png',
    'assets/images/peace.png',
    'assets/images/shocked.png',
    'assets/images/face_filter.png',
    'https://picsum.photos/seed/elibook-photo-1/500/500',
    'https://picsum.photos/seed/elibook-photo-2/500/500',
    'https://picsum.photos/seed/elibook-photo-3/500/500',
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => _FollowState(),
      child: DefaultTabController(
        length: 3,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(child: _profileHeader(context)),
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarHeader(
                TabBar(
                  labelColor: FB_DARK_PRIMARY,
                  unselectedLabelColor: Colors.grey.shade700,
                  indicatorColor: FB_PRIMARY,
                  tabs: const [
                    Tab(text: 'Posts'),
                    Tab(text: 'About'),
                    Tab(text: 'Photos'),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              ListView(
                padding: EdgeInsets.zero,
                children: const [
                  PostCard(
                    userName: _name,
                    postContent:
                        'My code works. Please nobody breathe near the laptop.',
                    numOfLikes: 24,
                    date: 'December 4',
                  ),
                  PostCard(
                    userName: _name,
                    postContent: 'Brain: 47 tabs open. Face: this donkey.',
                    numOfLikes: 18,
                    date: 'December 3',
                    imageUrl: 'assets/images/DONKEY.png',
                  ),
                  PostCard(
                    userName: _name,
                    postContent: 'Camera on by accident. Now the whole class knows my final form.',
                    numOfLikes: 12,
                    date: 'December 2',
                    imageUrl: 'assets/images/face_filter.png',
                  ),
                ],
              ),
              ListView(
                padding: EdgeInsets.zero,
                children: const [
                  CustomInformation(
                    atProfile: true,
                    name: 'Studies',
                    post: 'INF241 Mobile Programming',
                    postPrefix: '',
                    description: 'Learning Flutter and building mobile apps.',
                    icon: Icons.school_outlined,
                  ),
                  Divider(height: 1),
                  CustomInformation(
                    atProfile: true,
                    name: 'Project',
                    post: 'Elibook',
                    postPrefix: '',
                    description:
                        'A social feed made for mobile programming labs.',
                    icon: Icons.phone_android_outlined,
                  ),
                ],
              ),
              GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _photos.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) => ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: MediaImage(source: _photos[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileHeader(BuildContext context) {
    final follow = context.watch<_FollowState>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 204,
          child: Stack(
            children: [
              const SizedBox(
                height: 160,
                width: double.infinity,
                child: MediaImage(
                  source: 'https://picsum.photos/seed/elibook-cover/1200/450',
                ),
              ),
              Positioned(
                left: 20,
                bottom: 0,
                child: Container(
                  width: 88,
                  height: 88,
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const ClipOval(
                    child: MediaImage(source: '', fallbackLabel: 'E'),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                _name,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${128 + (follow.isFollowing ? 1 : 0)}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const TextSpan(text: ' followers  ·  '),
                    const TextSpan(
                      text: '64',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const TextSpan(text: ' following'),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                children: [
                  CustomButton(
                    label: follow.isFollowing ? 'Following' : 'Follow',
                    onPressed: follow.toggle,
                  ),
                  CustomButton(
                    label: 'Message',
                    outlined: true,
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Messaging is coming soon.'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FollowState extends ChangeNotifier {
  bool isFollowing = false;

  void toggle() {
    isFollowing = !isFollowing;
    notifyListeners();
  }
}

class _TabBarHeader extends SliverPersistentHeaderDelegate {
  _TabBarHeader(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(color: Colors.white, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant _TabBarHeader oldDelegate) => false;
}
