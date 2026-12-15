
import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  final List<Map<String, dynamic>> posts = const [
    {
      'userName': 'Hanni Pham',
      'profileImage': 'assets/images/hanni_pfp.jpg',
      'postContent':
          'Sending love to everyone! Have a wonderful day. 💗',
      'date': 'December 14',
      'numOfLikes': 25000,
      'hasImage': true,
      'postImage': 'assets/images/hanni_portrait.jpg',
      'imageAspectRatio': 0.8,
      'comments': ['So pretty! 💗', 'Our Hanni!'],
    },
    {
      'userName': 'AfterHours',
      'postContent':
          'Some nights you just overthink everything and suddenly it is 2 AM.',
      'date': 'December 14',
      'numOfLikes': 342,
      'hasImage': false,
      'comments': [
        'Why is this so accurate?',
        'Me every single night.',
      ],
    },
    {
      'userName': 'Danielle Marsh',
      'profileImage': 'assets/images/danielle_pfp.jpg',
      'postContent': 'A little sunshine for your day! ☀️',
      'date': 'December 14',
      'numOfLikes': 28000,
      'hasImage': true,
      'postImage': 'assets/images/danielle_portrait.jpg',
      'imageAspectRatio': 0.8,
      'comments': ['Beautiful Danielle!', 'Our sunshine! ☀️'],
    },
    {
      'userName': 'NoContextClub',
      'postContent':
          'No context. Just another day on the internet.',
      'date': 'December 13',
      'numOfLikes': 1250,
      'hasImage': true,
      'postImage': 'assets/images/meme_02.jpg',
      'imageAspectRatio': 1.0,
      'comments': [
        'HAHAHAHA 😭',
        'This is so random.',
      ],
    },
    {
      'userName': 'Cortis',
      'profileImage': 'assets/images/cortis_pfp.jpg',
      'postContent': 'A little update for everyone! 💙',
      'date': 'December 13',
      'numOfLikes': 18000,
      'hasImage': true,
      'postImage': 'assets/images/cortis_group.jpg',
      'imageAspectRatio': 1.78,
      'comments': ['Love this group!', 'Cortis! 💙'],
    },
    {
      'userName': 'Saint Aurelle',
      'postContent':
          'Does anyone know a good everyday perfume that smells clean and expensive but is not too strong?',
      'date': 'December 13',
      'numOfLikes': 86,
      'hasImage': false,
      'comments': [
        'Try something with a soft musk scent!',
        'I recommend checking out clean floral fragrances.',
      ],
    },
    {
      'userName': 'Sino Nag-Ano-Ano Diyan?',
      'postContent': 'Me be like: 😭',
      'date': 'December 12',
      'numOfLikes': 3400,
      'hasImage': true,
      'postImage': 'assets/images/meme_01.jpg',
      'imageAspectRatio': 1.0,
      'comments': [
        'HAHAHAHA same!',
        'Why is this literally me?',
      ],
    },
    {
      'userName': 'NewJeans',
      'profileImage': 'assets/images/newjeans_pfp.jpg',
      'postContent':
          'OT5 forever. Celebrating the memories, music, and moments that brought everyone together. Thank you for all the love! 💙',
      'date': 'December 12',
      'numOfLikes': 32000,
      'hasImage': false,
      'comments': [
        'Always OT5! 💙',
        'Forever supporting all five!',
      ],
    },
    {
      'userName': 'Doomsdayfiles',
      'profileImage': 'assets/images/doomsdayfiles_pfp.jpg',
      'postContent':
          'AVENGERS: DOOMSDAY. The next chapter is coming. What are your biggest theories about the movie?',
      'date': 'December 11',
      'numOfLikes': 520,
      'hasImage': false,
      'comments': [
        'I cannot wait!',
        'The theories are getting wild.',
      ],
    },
    {
      'userName': 'August Laurent',
      'postContent':
          'Looking for a good mechanical keyboard. Something minimal, preferably dark-colored. Any recommendations?',
      'date': 'December 11',
      'numOfLikes': 74,
      'hasImage': false,
      'comments': [
        'Try a black 75% mechanical keyboard!',
        'Keychron has some good options.',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      padding: const EdgeInsets.only(bottom: 10),
      itemBuilder: (context, index) {
        final post = posts[index];

        return PostCard(
          userName: post['userName'],
          profileImage: post['profileImage'],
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
}
