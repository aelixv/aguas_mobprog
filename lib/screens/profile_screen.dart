
import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isFollowing = false;

  final List<Map<String, dynamic>> posts = [
    {
      'postContent':
          'Honestly, college is getting exhausting lately. There are so many activities, deadlines, and things to study, and sometimes I don’t even know where to start. Just trying to survive one requirement at a time. 😭',
      'date': 'December 15',
      'numOfLikes': 18,
      'hasImage': false,
      'comments': [
        'Same here! 😭',
        'One requirement at a time. We can do this!',
      ],
    },
    {
      'postContent':
          'A little study session. Trying to stay productive today!',
      'date': 'December 14',
      'numOfLikes': 32,
      'hasImage': true,
      'postImage': 'assets/images/post_01.jpg',
      'imageAspectRatio': 1.0,
      'comments': [
        'Good luck with your studies!',
        'Study hard!',
      ],
    },
    {
      'postContent':
          'Taking a little break and enjoying the view. ♡',
      'date': 'December 12',
      'numOfLikes': 24,
      'hasImage': true,
      'postImage': 'assets/images/post_02.jpg',
      'imageAspectRatio': 1.0,
      'comments': [
        'Beautiful view!',
      ],
    },
  ];

  final List<String> photos = [
    'assets/images/post_01.jpg',
    'assets/images/post_02.jpg',
    'assets/images/post_03.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Expanded(
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 190,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              SizedBox(
                                width: double.infinity,
                                height: 150,
                                child: Image.asset(
                                  'assets/images/cover_photo.jpg',
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) {
                                    return Container(
                                      color: Colors.blueGrey.shade200,
                                      child: const Icon(
                                        Icons.landscape,
                                        size: 50,
                                        color: Colors.white,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Positioned(
                                left: 20,
                                bottom: 0,
                                child: CircleAvatar(
                                  radius: 43,
                                  backgroundColor: Colors.white,
                                  child: CircleAvatar(
                                    radius: 39,
                                    backgroundColor: FB_LIGHT_PRIMARY,
                                    backgroundImage: const AssetImage(
                                      'assets/images/profile_pic.jpg',
                                    ),
                                    onBackgroundImageError: (_, __) {},
                                    child: const SizedBox(),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 82,
                                bottom: 7,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt,
                                    size: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Ellamae Aguas',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  const Text(
                                    '134',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Text(
                                    ' followers  ·  ',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                  Text(
                                    isFollowing ? '74' : '73',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Text(
                                    ' following',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: CustomButton(
                                      text: isFollowing
                                          ? 'Following'
                                          : 'Follow',
                                      isPrimary: true,
                                      onPressed: () {
                                        setState(() {
                                          isFollowing = !isFollowing;
                                        });
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: CustomButton(
                                      text: 'Message',
                                      isPrimary: false,
                                      onPressed: () {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Messaging is not available yet.',
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: _TabBarDelegate(
                      const TabBar(
                        labelColor: FB_PRIMARY,
                        unselectedLabelColor: Colors.black87,
                        indicatorColor: FB_PRIMARY,
                        indicatorWeight: 3,
                        tabs: [
                          Tab(text: 'Posts'),
                          Tab(text: 'About'),
                          Tab(text: 'Photos'),
                        ],
                      ),
                    ),
                  ),
                ];
              },
              body: TabBarView(
                children: [
                  buildPostsTab(),
                  buildAboutTab(),
                  buildPhotosTab(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPostsTab() {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 15),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

        return PostCard(
          userName: 'Ellamae Aguas',
          profileImage: 'assets/images/profile_pic.jpg',
          postContent: post['postContent'],
          date: post['date'],
          numOfLikes: post['numOfLikes'],
          hasImage: post['hasImage'],
          postImage: post['postImage'],
          imageAspectRatio: post['imageAspectRatio'] ?? 1.0,
          initialComments: List<String>.from(
            post['comments'] ?? [],
          ),
        );
      },
    );
  }

  Widget buildAboutTab() {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'About',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        buildAboutItem(
          Icons.music_note,
          'Favorite Music',
          'Everything is Blue – Halsey',
        ),
        buildAboutItem(
          Icons.school_outlined,
          'Education',
          'National University – Manila',
        ),
        buildAboutItem(
          Icons.computer,
          'Course',
          'BS Information Technology',
        ),
        buildAboutItem(
          Icons.menu_book,
          'Specialization',
          'Mobile and Web Applications',
        ),
        buildAboutItem(
          Icons.calendar_today,
          'Year Level',
          '3rd Year College',
        ),
        buildAboutItem(
          Icons.location_on_outlined,
          'Lives in',
          'Madrid, Spain',
        ),
        buildAboutItem(
          Icons.cake_outlined,
          'Birthday',
          'November 18',
        ),
      ],
    );
  }

  Widget buildAboutItem(
    IconData icon,
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.grey.shade600, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPhotosTab() {
    return GridView.builder(
      padding: const EdgeInsets.all(5),
      itemCount: photos.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemBuilder: (context, index) {
        return Image.asset(
          photos[index],
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) {
            return Container(
              color: Colors.grey.shade200,
              child: const Icon(
                Icons.image,
                color: Colors.grey,
                size: 35,
              ),
            );
          },
        );
      },
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  const _TabBarDelegate(this.tabBar);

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
    return Container(
      color: Colors.white,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) {
    return false;
  }
}
