
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? profileImage;
  final String? postImage;
  final double imageAspectRatio;
  final List<String> initialComments;

  const NewsFeedCard({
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
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  late List<String> comments;
  final TextEditingController commentController =
      TextEditingController();

  bool showComments = false;

  @override
  void initState() {
    super.initState();
    comments = List<String>.from(widget.initialComments);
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
            // Profile and user information
            Row(
              children: [
                CircleAvatar(
  radius: 22.r,
  backgroundColor: FB_LIGHT_PRIMARY,
  child: widget.profileImage != null
      ? ClipOval(
          child: Image.asset(
            widget.profileImage!,
            width: 44.r,
            height: 44.r,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.person,
                color: Colors.white,
              );
            },
          ),
        )
      : const Icon(
          Icons.person,
          color: Colors.white,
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
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: 14.sp,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),

            SizedBox(height: 12.h),

            // Post caption
            CustomText(
              text: widget.postContent,
              fontSize: 14.sp,
              color: Colors.black,
            ),

            // Post image
            if (widget.hasImage) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: AspectRatio(
                  aspectRatio: widget.imageAspectRatio,
                  child: widget.postImage != null
                      ? Image.asset(
                          widget.postImage!,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return _imagePlaceholder();
                          },
                        )
                      : _imagePlaceholder(),
                ),
              ),
            ],

            SizedBox(height: 10.h),

            // Like count
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  size: 16,
                  color: FB_PRIMARY,
                ),
                SizedBox(width: 5.w),
                CustomText(
                  text: widget.numOfLikes.toString(),
                  fontSize: 12.sp,
                  color: Colors.grey,
                ),
              ],
            ),

            const Divider(height: 20),

            // Like, Comment and Share buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: () {
                    debugPrint('Liked post');
                  },
                  icon: const Icon(Icons.thumb_up_outlined),
                  label: const Text('Like'),
                ),
                TextButton.icon(
                  onPressed: () {
                    FocusScope.of(context).requestFocus(
                      FocusNode(),
                    );
                  },
                  icon: const Icon(Icons.comment_outlined),
                  label: const Text('Comment'),
                ),
                TextButton.icon(
                  onPressed: () {
                    debugPrint('Share pressed');
                  },
                  icon: const Icon(Icons.share_outlined),
                  label: const Text('Share'),
                ),
              ],
            ),

            const Divider(height: 15),

            // Write a comment
            Row(
              children: [
                const Icon(
                  Icons.person,
                  size: 25,
                  color: Colors.black,
                ),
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
                  icon: const Icon(
                    Icons.send,
                    color: FB_PRIMARY,
                  ),
                ),
              ],
            ),

            // View comments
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

            // Display comments
            if (showComments)
              ...comments.map(
                (comment) => Padding(
                  padding: EdgeInsets.only(
                    top: 8.h,
                    left: 8.w,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.person,
                        size: 22,
                        color: Colors.grey,
                      ),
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

  Widget _imagePlaceholder() {
    return Container(
      color: Colors.grey.shade300,
      width: double.infinity,
      child: const Center(
        child: Icon(
          Icons.image,
          size: 50,
          color: Colors.grey,
        ),
      ),
    );
  }
}
