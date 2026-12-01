
import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        NewsFeedCard(
          userName: 'Cyrus Robles',
          postContent: 'Kamusta! Welcome to my Facebook newsfeed.',
          numOfLikes: 100,
          date: 'October 11',
        ),

        NewsFeedCard(
          userName: 'Roben Juanatas',
          postContent: 'Kicking off the holiday season with ICpEP-NCR!',
          numOfLikes: 200,
          hasImage: true,
          profileImage: 'assets/images/profile.jpg',
          postImage: 'assets/images/post1.jpg',
          date: 'December 2',
        ),

        NewsFeedCard(
          userName: 'John Smith',
          postContent: 'Enjoying my day with friends!',
          numOfLikes: 50,
          hasImage: true,
          date: 'December 1',
        ),
      ],
    );
  }
}
