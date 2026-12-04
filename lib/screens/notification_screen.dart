import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/notification.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Sample data, reused in a loop to make 20 notifications
  static const List<String> _names = [
    'Michael Batugo',
    'Roben Juanatas',
    'Anna Reyes',
    'Mark Santos',
    'Liza Cruz',
  ];

  static const List<String> _posts = [
    'Post',
    'Photo',
    'Story',
    'Video',
  ];

  static const List<String> _descriptions = [
    'Liked your post',
    'Commented on your photo',
    'Shared your story',
    'Mentioned you in a comment',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: 20, // 20 notifications
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return NotificationItem(
            name: _names[index % _names.length],
            post: _posts[index % _posts.length],
            description:
                '${_descriptions[index % _descriptions.length]} (#${index + 1})',
          );
        },
      ),
    );
  }
}