import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

/// The data for one post. The card is built from this, so adding a post
/// only means adding one more entry to the list below.
class PostData {
  const PostData({
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.hasPhoto = false,
    this.avatarSource,
    this.photoSource,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final bool hasPhoto;
  final String? avatarSource;
  final String? photoSource;
}

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<PostData> posts = [
    PostData(
      userName: 'Rosalyn Rhiana',
      postContent: 'Mentally on sem break. Physically in the attendance sheet.',
      numOfLikes: 100,
      date: 'October 11',
      avatarSource: 'assets/images/DONKEY.png',
    ),
    PostData(
      userName: 'Alonzo Torres',
      postContent: 'Me sneaking into class like hindi ako 30 minutes late.',
      numOfLikes: 200,
      date: 'October 15',
      hasPhoto: true,
      photoSource: 'assets/images/spongebob_huss.png',
    ),
    PostData(
      userName: 'Bea Mendoza',
      postContent:
          'Me pretending I understand while the prof adds another widget.',
      numOfLikes: 58,
      date: 'October 20',
      hasPhoto: true,
      photoSource: 'assets/images/DONKEY.png',
    ),
    PostData(
      userName: 'Carlo Villanueva',
      postContent: 'Nag-open lang ng VS Code. Kailangan ko na agad ng break.',
      numOfLikes: 12,
      date: 'October 24',
    ),
    PostData(
      userName: 'Denise Ramos',
      postContent: '99% done na raw. Yung 1%? The entire project.',
      numOfLikes: 341,
      date: 'October 29',
      hasPhoto: true,
      photoSource: 'assets/images/almost.png',
    ),
    PostData(
      userName: 'Enzo Garcia',
      postContent:
          'Me hearing may quiz... then remembering absent din si prof.',
      numOfLikes: 77,
      date: 'November 3',
      hasPhoto: true,
      photoSource: 'assets/images/reaction_pair.png',
    ),
    PostData(
      userName: 'Faith Navarro',
      postContent:
          'Coffee is my state management. Without it, everything crashes.',
      numOfLikes: 25,
      date: 'November 8',
    ),
    PostData(
      userName: 'Gabriel Santos',
      postContent: 'Me after submitting at 11:59 PM: peace be with my grades.',
      numOfLikes: 156,
      date: 'November 14',
      hasPhoto: true,
      photoSource: 'assets/images/peace.png',
    ),
    PostData(
      userName: 'Hannah Cruz',
      postContent:
          'When the group leader says we present today. I AM the group leader.',
      numOfLikes: 89,
      date: 'November 20',
      hasPhoto: true,
      photoSource: 'assets/images/shocked.png',
    ),
    PostData(
      userName: 'Ivan Reyes',
      postContent: 'Good morning sa lahat, except sa missing semicolon.',
      numOfLikes: 7,
      date: 'November 26',
      avatarSource: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // ListView.builder creates each card only when it scrolls into view.
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          date: post.date,
          avatarUrl:
              post.avatarSource ?? 'https://i.pravatar.cc/150?img=${index + 1}',
          imageUrl: post.hasPhoto
              ? post.photoSource ??
                    'https://picsum.photos/seed/elibook$index/800/450'
              : null,
        );
      },
    );
  }
}
