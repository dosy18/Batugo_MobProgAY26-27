import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Icon(Icons.person),
                SizedBox(
                  width: ScreenUtil().setWidth(10),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(
                          width: ScreenUtil().setWidth(3),
                        ),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            // Post Content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            hasImage == true
                ? const SizedBox(
                    height: 180,
                    width: double.infinity,
                    child: Placeholder(),
                  )
                : SizedBox(
                    height: ScreenUtil().setHeight(1),
                  ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () {
                    print('Liked');
                  },
                  icon: const Icon(
                    Icons.thumb_up,
                    color: FB_DARK_PRIMARY,
                  ),
                  label: CustomText(
                    text: numOfLikes.toString(),
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.comment,
                    color: FB_DARK_PRIMARY,
                  ),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.redo,
                    color: FB_DARK_PRIMARY,
                  ),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: FB_DARK_PRIMARY,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.person),
                SizedBox(
                  width: ScreenUtil().setWidth(10),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.fromLTRB(ScreenUtil().setSp(10), 0, 0, 0),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: ScreenUtil().setHeight(10),
            ),
            CustomText(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
=======

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';

import '../screens/detail_screen.dart';

import 'custom_text.dart';

class PostCard extends StatefulWidget {

  final String userName;

  final String postContent;

  final String date;

  final int numOfLikes;

  final String imageUrl;

  final String profileImageUrl;

  const PostCard({

    super.key,

    required this.userName,

    required this.postContent,

    required this.numOfLikes,

    required this.date,

    this.imageUrl = '',

    this.profileImageUrl = '',

  });

  @override

  State<PostCard> createState() => _PostCardState();

}

class _PostCardState extends State<PostCard> {

  late int _likes;

  bool _isLiked = false;

  @override

  void initState() {

    super.initState();

    _likes = widget.numOfLikes;

  }

  Widget _buildProfileAvatar() {

    if (widget.profileImageUrl.isEmpty) {

      return CircleAvatar(

        radius: ScreenUtil().setSp(18),

        backgroundColor: Colors.grey[300],

        child: const Icon(Icons.person, color: Colors.black54),

      );

    }

    if (widget.profileImageUrl.startsWith('http://') ||

        widget.profileImageUrl.startsWith('https://')) {

      return CircleAvatar(

        radius: ScreenUtil().setSp(18),

        backgroundImage: NetworkImage(widget.profileImageUrl),

      );

    }

    return CircleAvatar(

      radius: ScreenUtil().setSp(18),

      backgroundImage: AssetImage(widget.profileImageUrl),

    );

  }

  Widget _buildPostImage() {

    if (widget.imageUrl.isEmpty) {

      return const SizedBox.shrink();

    }

    final bool isNetwork = widget.imageUrl.startsWith('http://') ||

        widget.imageUrl.startsWith('https://');

    return Padding(

      padding: EdgeInsets.only(top: ScreenUtil().setHeight(10)),

      child: ClipRRect(

        borderRadius: BorderRadius.circular(8),

        child: isNetwork

            ? Image.network(

                widget.imageUrl,

                width: double.infinity,

                height: ScreenUtil().setHeight(200),

                fit: BoxFit.cover,

                errorBuilder: (_, _, _) => Container(

                  height: ScreenUtil().setHeight(150),

                  color: Colors.grey[200],

                  alignment: Alignment.center,

                  child: const Icon(Icons.broken_image, color: Colors.grey),

                ),

              )

            : Image.asset(

                widget.imageUrl,

                width: double.infinity,

                height: ScreenUtil().setHeight(200),

                fit: BoxFit.cover,

                errorBuilder: (_, _, _) => Container(

                  height: ScreenUtil().setHeight(150),

                  color: Colors.grey[200],

                  alignment: Alignment.center,

                  child:

                      const Icon(Icons.image_not_supported, color: Colors.grey),

                ),

              ),

      ),

    );

  }

  @override

  Widget build(BuildContext context) {

    return InkWell(

      onTap: () {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (context) => DetailScreen(

              userName: widget.userName,

              postContent: widget.postContent,

              date: widget.date,

              numOfLikes: _likes,

              imageUrl: widget.imageUrl,

              profileImageUrl: widget.profileImageUrl,

            ),

          ),

        );

      },

      child: Card(

        margin: EdgeInsets.all(ScreenUtil().setSp(10)),

        color: Colors.white,

        child: Padding(

          padding: EdgeInsets.all(ScreenUtil().setSp(12)),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Row(

                children: [

                  _buildProfileAvatar(),

                  SizedBox(width: ScreenUtil().setWidth(10)),

                  Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      CustomText(

                        text: widget.userName,

                        fontSize: ScreenUtil().setSp(15),

                        fontWeight: FontWeight.bold,

                        color: Colors.black,

                      ),

                      Row(

                        children: [

                          CustomText(

                            text: widget.date,

                            fontSize: ScreenUtil().setSp(12),

                            color: Colors.grey,

                          ),

                          SizedBox(width: ScreenUtil().setWidth(4)),

                          Icon(

                            Icons.public,

                            size: ScreenUtil().setSp(12),

                            color: Colors.grey,

                          ),

                        ],

                      ),

                    ],

                  ),

                  const Spacer(),

                  const Icon(Icons.more_horiz),

                ],

              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              CustomText(

                text: widget.postContent,

                fontSize: ScreenUtil().setSp(14),

                color: Colors.black,

              ),

              _buildPostImage(),

              SizedBox(height: ScreenUtil().setHeight(10)),

              Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Row(

                    children: [

                      Icon(

                        Icons.thumb_up,

                        size: ScreenUtil().setSp(16),

                        color: FB_PRIMARY,

                      ),

                      SizedBox(width: ScreenUtil().setWidth(5)),

                      CustomText(

                        text: '$_likes',

                        fontSize: ScreenUtil().setSp(12),

                        color: Colors.grey,

                      ),

                    ],

                  ),

                  CustomText(

                    text: 'View comments',

                    fontSize: ScreenUtil().setSp(12),

                    color: Colors.grey,

                  ),

                ],

              ),

              const Divider(),

              Row(

                mainAxisAlignment: MainAxisAlignment.spaceAround,

                children: [

                  TextButton.icon(

                    onPressed: () {

                      setState(() {

                        _isLiked = !_isLiked;

                        _likes += _isLiked ? 1 : -1;

                      });

                    },

                    icon: Icon(

                      _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,

                      color: _isLiked ? FB_PRIMARY : Colors.grey[700],

                      size: ScreenUtil().setSp(18),

                    ),

                    label: CustomText(

                      text: 'Like',

                      fontSize: ScreenUtil().setSp(12),

                      color: _isLiked ? FB_PRIMARY : Colors.grey[700]!,

                    ),

                  ),

                  TextButton.icon(

                    onPressed: () {},

                    icon: Icon(

                      Icons.comment_outlined,

                      color: Colors.grey[700],

                      size: ScreenUtil().setSp(18),

                    ),

                    label: CustomText(

                      text: 'Comment',

                      fontSize: ScreenUtil().setSp(12),

                      color: Colors.grey[700]!,

                    ),

                  ),

                  TextButton.icon(

                    onPressed: () {},

                    icon: Icon(

                      Icons.share_outlined,

                      color: Colors.grey[700],

                      size: ScreenUtil().setSp(18),

                    ),

                    label: CustomText(

                      text: 'Share',

                      fontSize: ScreenUtil().setSp(12),

                      color: Colors.grey[700]!,

                    ),

                  ),

                ],

              ),

            ],

          ),

        ),

      ),

    );

  }

}
 
>>>>>>> 7b76812 (Initial Flutter commit)
