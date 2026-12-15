
import 'package:flutter/material.dart';

class CustomInfo extends StatelessWidget {
  final String name;
  final String? profileImage;
  final String description;
  final String time;
  final String type;
  final bool isNew;

  const CustomInfo({
    super.key,
    required this.name,
    this.profileImage,
    required this.description,
    required this.time,
    required this.type,
    this.isNew = false,
  });

  IconData get notificationIcon {
    switch (type) {
      case 'like':
        return Icons.thumb_up;
      case 'comment':
        return Icons.chat_bubble;
      case 'photo':
      case 'post':
        return Icons.photo_camera;
      case 'live':
        return Icons.videocam;
      case 'birthday':
        return Icons.cake;
      case 'follow':
        return Icons.person_add;
      case 'mention':
        return Icons.alternate_email;
      case 'share':
        return Icons.share;
      default:
        return Icons.notifications;
    }
  }

  Color get notificationColor {
    switch (type) {
      case 'like':
        return Colors.blue;
      case 'comment':
        return Colors.green;
      case 'photo':
      case 'post':
        return Colors.deepPurple;
      case 'live':
        return Colors.red;
      case 'birthday':
        return Colors.pink;
      case 'follow':
        return Colors.teal;
      case 'mention':
        return Colors.orange;
      case 'share':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
  }

  Widget buildProfilePicture() {
    final path = profileImage;
    final isNetwork = path != null &&
        (path.startsWith('http://') ||
            path.startsWith('https://'));

    Widget fallback() {
      return const Icon(
        Icons.person,
        color: Colors.white,
        size: 30,
      );
    }

    return CircleAvatar(
      radius: 25,
      backgroundColor: Colors.blue.shade100,
      child: path == null || path.trim().isEmpty
          ? fallback()
          : ClipOval(
              child: isNetwork
                  ? Image.network(
                      path,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => fallback(),
                    )
                  : Image.asset(
                      path,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => fallback(),
                    ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isNew ? const Color(0xFFEFF6FF) : Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 14,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              buildProfilePicture(),
              Positioned(
                bottom: -2,
                right: -3,
                child: CircleAvatar(
                  radius: 11,
                  backgroundColor: Colors.white,
                  child: Icon(
                    notificationIcon,
                    size: 14,
                    color: notificationColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      height: 1.4,
                    ),
                    children: [
                      TextSpan(
                        text: name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const TextSpan(text: ' '),
                      TextSpan(text: description),
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: type == 'live'
                        ? Colors.red
                        : Colors.grey.shade600,
                    fontWeight: type == 'live'
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),
          const Icon(Icons.more_horiz, color: Colors.grey),
        ],
      ),
    );
  }
}
