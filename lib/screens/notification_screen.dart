import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
<<<<<<< HEAD
import '../widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: const [
          CustomInfo(
            name: 'Michael Batugo',
            post: 'Post',
            description: 'Liked your post (#1)',
          ),
          Divider(),
          CustomInfo(
            name: 'Roben Juanatas',
            post: 'Photo',
            description: 'Commented on your photo (#2)',
          ),
          Divider(),
          CustomInfo(
            name: 'Anna Reyes',
            post: 'Story',
            description: 'Shared your story (#3)',
          ),
          Divider(),
          CustomInfo(
            name: 'Mark Santos',
            post: 'Video',
            description: 'Mentioned you in a comment (#4)',
          ),
          Divider(),
        ],
      ),
    );
  }
}
=======

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Card(
          margin: EdgeInsets.all(10.w),
          child: Padding(
            padding: EdgeInsets.all(10.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(radius: 18.r, child: const Icon(Icons.person)),

                SizedBox(width: 10.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Test",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text("Posted Post"),
                      Text("Description", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),

                const Icon(Icons.more_horiz),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
>>>>>>> 7b76812 (Initial Flutter commit)
