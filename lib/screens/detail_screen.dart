import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';
// ignore: must_be_immutable
class DetailScreen extends StatefulWidget {
 final String userName;
 final String postContent;
 final String date;
 int numOfLikes;
 final String imageUrl;
 final String profileImageUrl;
 DetailScreen({
   super.key,
   required this.userName,
   required this.postContent,
   this.numOfLikes = 0,
   required this.date,
   this.imageUrl = '',
   this.profileImageUrl = '',
 });
 @override
 State<DetailScreen> createState() => _DetailScreenState();
}
class _DetailScreenState extends State<DetailScreen> {
 late int _likes;
 bool _isLiked = false;
 @override
 void initState() {
   super.initState();
   _likes = widget.numOfLikes;
 }
 Widget _buildPostImage() {
   if (widget.imageUrl.isEmpty) {
     return SizedBox(height: ScreenUtil().setHeight(0));
   }
   final bool isNetwork = widget.imageUrl.startsWith('http://') ||
       widget.imageUrl.startsWith('https://');
   return isNetwork
       ? Image.network(
           widget.imageUrl,
           width: double.infinity,
           fit: BoxFit.cover,
           errorBuilder: (_, _, _) => const SizedBox.shrink(),
         )
       : Image.asset(
           widget.imageUrl,
           width: double.infinity,
           fit: BoxFit.cover,
           errorBuilder: (_, _, _) => const SizedBox.shrink(),
         );
 }
 Widget _buildProfileAvatar() {
   if (widget.profileImageUrl.isEmpty) {
     return CircleAvatar(
       radius: ScreenUtil().setSp(25),
       backgroundColor: Colors.grey[300],
       child: const Icon(Icons.person, color: Colors.black),
     );
   }
   final bool isNetwork = widget.profileImageUrl.startsWith('http://') ||
       widget.profileImageUrl.startsWith('https://');
   return CircleAvatar(
     radius: ScreenUtil().setSp(25),
     backgroundImage: isNetwork
         ? NetworkImage(widget.profileImageUrl)
         : AssetImage(widget.profileImageUrl) as ImageProvider,
   );
 }
 @override
 Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       backgroundColor: Colors.white,
       iconTheme: const IconThemeData(color: Colors.black),
       centerTitle: true,
       title: CustomText(
         text: widget.userName,
         fontSize: ScreenUtil().setSp(20),
         color: Colors.black,
         fontWeight: FontWeight.bold,
       ),
     ),
     body: Container(
       color: Colors.white,
       height: ScreenUtil().screenHeight,
       child: SingleChildScrollView(
         child: Column(
           children: [
             _buildPostImage(),
             SizedBox(height: ScreenUtil().setHeight(20)),
             Container(
               padding: EdgeInsets.symmetric(
                 horizontal: ScreenUtil().setWidth(20),
               ),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.start,
                 children: [
                   _buildProfileAvatar(),
                   SizedBox(width: ScreenUtil().setWidth(10)),
                   Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       CustomText(
                         text: widget.userName,
                         fontSize: ScreenUtil().setSp(20),
                         color: Colors.black,
                         fontWeight: FontWeight.bold,
                       ),
                       Row(
                         mainAxisAlignment: MainAxisAlignment.start,
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                           CustomText(
                             text: widget.date,
                             fontSize: ScreenUtil().setSp(15),
                             color: Colors.grey,
                           ),
                           SizedBox(width: ScreenUtil().setWidth(3)),
                           Icon(
                             Icons.public,
                             color: Colors.grey,
                             size: ScreenUtil().setSp(18),
                           ),
                         ],
                       ),
                     ],
                   ),
                   const Spacer(),
                   const Icon(Icons.more_horiz),
                 ],
               ),
             ),
             SizedBox(height: ScreenUtil().setHeight(15)),
             Container(
               padding: EdgeInsets.symmetric(
                 horizontal: ScreenUtil().setWidth(20),
               ),
               alignment: Alignment.centerLeft,
               child: CustomText(
                 text: widget.postContent,
                 fontSize: ScreenUtil().setSp(18),
                 color: Colors.black,
               ),
             ),
             SizedBox(height: ScreenUtil().setHeight(30)),
             const Divider(),
             Container(
               padding: EdgeInsets.symmetric(
                 horizontal: ScreenUtil().setWidth(20),
               ),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                       color: FB_PRIMARY,
                     ),
                     label: CustomText(
                       text: (_likes == 0) ? 'Like' : _likes.toString(),
                       fontSize: ScreenUtil().setSp(12),
                       color: FB_PRIMARY,
                     ),
                   ),
                   TextButton.icon(
                     onPressed: () {},
                     icon: const Icon(
                       Icons.comment,
                       color: FB_PRIMARY,
                     ),
                     label: CustomText(
                       text: 'Comment',
                       fontSize: ScreenUtil().setSp(12),
                       color: FB_PRIMARY,
                     ),
                   ),
                   TextButton.icon(
                     onPressed: () {},
                     icon: const Icon(
                       Icons.redo,
                       color: FB_PRIMARY,
                     ),
                     label: CustomText(
                       text: 'Share',
                       fontSize: ScreenUtil().setSp(12),
                       color: FB_PRIMARY,
                     ),
                   ),
                 ],
               ),
             ),
           ],
         ),
       ),
     ),
   );
 }
}