import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
<<<<<<< HEAD
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
=======
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final Widget icon;
  final String profileImageUrl;
  final String imageUrl;
  final bool atProfile;
  final String date;
  final int numOfLikes;
  const CustomInformation({
>>>>>>> 7b76812 (Initial Flutter commit)
    super.key,
    required this.name,
    required this.post,
    required this.description,
<<<<<<< HEAD
  });

  final String name;
  final String post;
  final String description;
=======
    this.icon = const Icon(Icons.person),
    this.profileImageUrl = '',
    this.imageUrl = '',
    this.atProfile = false,
    this.date = '',
    this.numOfLikes = 0,
  });
  Widget _buildAvatar() {
    final String img = profileImageUrl.isNotEmpty ? profileImageUrl : imageUrl;
    if (img.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(22),
        backgroundColor: Colors.grey[200],
        child: icon,
      );
    }
    final bool isNetwork =
        img.startsWith('http://') || img.startsWith('https://');
    return CircleAvatar(
      radius: ScreenUtil().setSp(22),
      backgroundImage: isNetwork
          ? NetworkImage(img)
          : AssetImage(img) as ImageProvider,
    );
  }
>>>>>>> 7b76812 (Initial Flutter commit)

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
<<<<<<< HEAD
      child: Row(
        children: [
          Icon(
            Icons.person,
            size: ScreenUtil().setSp(50),
          ),
          SizedBox(
            width: ScreenUtil().setWidth(10),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: name,
                fontSize: ScreenUtil().setSp(20),
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
              CustomText(
                text: 'Posted: $post',
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
              ),
              CustomText(
                text: description,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
                fontStyle: FontStyle.italic,
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
=======
      child: InkWell(
        onTap: () {
          if (!atProfile) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: description,
                  date: date.isEmpty ? 'Just now' : date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl,
                  profileImageUrl: profileImageUrl,
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            _buildAvatar(),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty) ...[
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade400,
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
>>>>>>> 7b76812 (Initial Flutter commit)
