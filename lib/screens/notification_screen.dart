
import 'package:flutter/material.dart';
import '../widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const String currentUserId = 'ellamae';

  final List<Map<String, dynamic>> allNotifications = const [
    // NEW NOTIFICATIONS
    {
      'recipientId': 'ellamae',
      'name': 'Hanni Pham',
      'profileImage': 'assets/images/hanni_pfp.jpg',
      'description': 'liked your photo.',
      'time': '2 minutes ago',
      'type': 'like',
      'isNew': true,
    },
    {
      'recipientId': 'ellamae',
      'name': 'Cortis',
      'profileImage': 'assets/images/cortis_pfp.jpg',
      'description': 'uploaded a new picture.',
      'time': '15 minutes ago',
      'type': 'photo',
      'isNew': true,
    },
    {
      'recipientId': 'ellamae',
      'name': 'Danielle Marsh',
      'profileImage': 'assets/images/danielle_pfp.jpg',
      'description': 'commented on your post: "Hope you are having a lovely day!"',
      'time': '30 minutes ago',
      'type': 'comment',
      'isNew': true,
    },
    {
      'recipientId': 'ellamae',
      'name': 'Hanni Pham',
      'profileImage': 'assets/images/hanni_pfp.jpg',
      'description': 'is live right now. Join the live video!',
      'time': 'Now',
      'type': 'live',
      'isNew': true,
    },
    {
      'recipientId': 'ellamae',
      'name': 'NoContextClub',
      'description': 'mentioned you in a comment.',
      'time': '45 minutes ago',
      'type': 'mention',
      'isNew': true,
    },
    {
      'recipientId': 'ellamae',
      'name': 'AfterHours',
      'description': 'liked your recent post.',
      'time': '1 hour ago',
      'type': 'like',
      'isNew': true,
    },
    {
      'recipientId': 'ellamae',
      'name': 'August Laurent',
      'description': 'replied to your comment.',
      'time': '1 hour ago',
      'type': 'comment',
      'isNew': true,
    },
    {
      'recipientId': 'ellamae',
      'name': 'Saint Aurelle',
      'description': 'started following you.',
      'time': '1 hour ago',
      'type': 'follow',
      'isNew': true,
    },

    // EARLIER NOTIFICATIONS
    {
      'recipientId': 'ellamae',
      'name': 'Danielle Marsh',
      'profileImage': 'assets/images/danielle_pfp.jpg',
      'description': 'Today is Danielle Marsh\'s birthday! Send your greetings.',
      'time': 'Today',
      'type': 'birthday',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'August Laurent',
      'description': 'mentioned you in a comment.',
      'time': '3 hours ago',
      'type': 'mention',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'NewJeans',
      'profileImage': 'assets/images/newjeans_pfp.jpg',
      'description': 'shared a new post.',
      'time': '5 hours ago',
      'type': 'post',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'Cortis',
      'profileImage': 'assets/images/cortis_pfp.jpg',
      'description': 'reacted to your picture.',
      'time': 'Yesterday',
      'type': 'like',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'NoContextClub',
      'description': 'commented on your post.',
      'time': 'Yesterday',
      'type': 'comment',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'AfterHours',
      'description': 'shared a new photo.',
      'time': 'Yesterday',
      'type': 'photo',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'Danielle Marsh',
      'profileImage': 'assets/images/danielle_pfp.jpg',
      'description': 'liked your comment.',
      'time': '2 days ago',
      'type': 'like',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'Hanni Pham',
      'profileImage': 'assets/images/hanni_pfp.jpg',
      'description': 'mentioned you in her post.',
      'time': '2 days ago',
      'type': 'mention',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'Saint Aurelle',
      'description': 'commented on your photo.',
      'time': '3 days ago',
      'type': 'comment',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'August Laurent',
      'description': 'started following you.',
      'time': '3 days ago',
      'type': 'follow',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'NewJeans',
      'profileImage': 'assets/images/newjeans_pfp.jpg',
      'description': 'liked your recent picture.',
      'time': '4 days ago',
      'type': 'like',
      'isNew': false,
    },
    {
      'recipientId': 'ellamae',
      'name': 'Cortis',
      'profileImage': 'assets/images/cortis_pfp.jpg',
      'description': 'shared a new update.',
      'time': '5 days ago',
      'type': 'post',
      'isNew': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final notifications = allNotifications
        .where((item) => item['recipientId'] == currentUserId)
        .toList();

    final newNotifications =
        notifications.where((item) => item['isNew'] == true).toList();

    final earlierNotifications =
        notifications.where((item) => item['isNew'] == false).toList();

    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      children: [
        if (newNotifications.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 18, 16, 10),
            child: Text(
              'New',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...newNotifications.map(
            (item) => NotificationItem(
              name: item['name'],
              profileImage: item['profileImage'],
              description: item['description'],
              time: item['time'],
              type: item['type'],
              isNew: true,
            ),
          ),
        ],
        if (earlierNotifications.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Text(
              'Earlier',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...earlierNotifications.map(
            (item) => NotificationItem(
              name: item['name'],
              profileImage: item['profileImage'],
              description: item['description'],
              time: item['time'],
              type: item['type'],
              isNew: false,
            ),
          ),
        ],
      ],
    );
  }
}
