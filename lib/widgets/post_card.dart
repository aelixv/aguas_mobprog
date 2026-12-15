
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? profileImage;
  final String? postImage;
  final double imageAspectRatio;
  final List<String> initialComments;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.profileImage,
    this.postImage,
    this.imageAspectRatio = 1.0,
    this.initialComments = const [],
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late List<String> comments;
  final TextEditingController commentController =
      TextEditingController();

  late int likes;
  bool isLiked = false;
  bool showComments = false;

  @override
  void initState() {
    super.initState();
    comments = List<String>.from(widget.initialComments);
    likes = widget.numOfLikes;
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  void addComment() {
    final comment = commentController.text.trim();

    if (comment.isEmpty) return;

    setState(() {
      comments.add(comment);
      commentController.clear();
      showComments = true;
    });

    FocusScope.of(context).unfocus();
  }

  Widget buildPostImage(String? path, {double? size}) {
    if (path == null || path.trim().isEmpty) {
      return const Icon(Icons.person, color: Colors.white);
    }

    final isNetwork = path.startsWith('http://') ||
        path.startsWith('https://');

    return ClipOval(
      child: isNetwork
          ? Image.network(
              path,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.person, color: Colors.white),
            )
          : Image.asset(
              path,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.person, color: Colors.white),
            ),
    );
  }

  Widget imagePlaceholder() {
    return Container(
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Center(
        child: Icon(Icons.image, size: 50, color: Colors.grey),
      ),
    );
  }

  Widget buildWallImage() {
    final path = widget.postImage;

    if (path == null || path.trim().isEmpty) {
      return imagePlaceholder();
    }

    final isNetwork = path.startsWith('http://') ||
        path.startsWith('https://');

    return isNetwork
        ? Image.network(
            path,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => imagePlaceholder(),
          )
        : Image.asset(
            path,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => imagePlaceholder(),
          );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10.w),
      elevation: 1,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22.r,
                  backgroundColor: FB_LIGHT_PRIMARY,
                  child: buildPostImage(
                    widget.profileImage,
                    size: 44.r,
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(height: 3.h),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 5.w),
                          Icon(Icons.public,
                              color: Colors.grey, size: 14.sp),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: 12.h),

            CustomText(
              text: widget.postContent,
              fontSize: 14.sp,
              color: Colors.black,
            ),

            if (widget.hasImage) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: AspectRatio(
                  aspectRatio: widget.imageAspectRatio,
                  child: buildWallImage(),
                ),
              ),
            ],

            SizedBox(height: 10.h),

            Row(
              children: [
                const Icon(Icons.thumb_up,
                    size: 16, color: FB_PRIMARY),
                SizedBox(width: 5.w),
                CustomText(
                  text: likes.toString(),
                  fontSize: 12.sp,
                  color: Colors.grey,
                ),
                const Spacer(),
                if (comments.isNotEmpty)
                  Text(
                    '${comments.length} comments',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ),
              ],
            ),

            const Divider(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      isLiked = !isLiked;
                      likes += isLiked ? 1 : -1;
                    });
                  },
                  icon: Icon(
                    isLiked
                        ? Icons.thumb_up
                        : Icons.thumb_up_outlined,
                    color: isLiked ? FB_PRIMARY : Colors.grey,
                  ),
                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: isLiked ? FB_PRIMARY : Colors.grey,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      showComments = !showComments;
                    });
                  },
                  icon: const Icon(Icons.comment_outlined),
                  label: const Text('Comment'),
                ),
                TextButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Share feature is not available yet.'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.share_outlined),
                  label: const Text('Share'),
                ),
              ],
            ),

            const Divider(height: 15),

            Row(
              children: [
                const Icon(Icons.person, size: 25),
                SizedBox(width: 8.w),
                Expanded(
                  child: TextField(
                    controller: commentController,
                    onSubmitted: (_) => addComment(),
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      hintStyle: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: addComment,
                  icon: const Icon(Icons.send, color: FB_PRIMARY),
                ),
              ],
            ),

            if (comments.isNotEmpty) ...[
              SizedBox(height: 8.h),
              GestureDetector(
                onTap: () {
                  setState(() {
                    showComments = !showComments;
                  });
                },
                child: Text(
                  showComments
                      ? 'Hide comments'
                      : 'View comments (${comments.length})',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
            ],

            if (showComments)
              ...comments.map(
                (comment) => Padding(
                  padding: EdgeInsets.only(top: 8.h, left: 8.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.person,
                          size: 22, color: Colors.grey),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          comment,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
