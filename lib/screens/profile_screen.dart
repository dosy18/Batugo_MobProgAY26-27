import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_button.dart';
<<<<<<< HEAD
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://images.unsplash.com/photo-1500382017468-9049fed747ef?auto=format&fit=crop&w=800&q=80',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            'https://images.unsplash.com/photo-1444464666168-49d633b86797?auto=format&fit=crop&w=300&q=80',
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Michael Batugo',
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '1M',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '1',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          onPressed: () {},
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: Colors.black,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(250),
                child: const TabBarView(
                  children: [
                    SingleChildScrollView(
                      child: PostCard(
                        userName: 'Test',
                        postContent: 'Test',
                        date: 'Test',
                      ),
                    ),
                    Center(child: Text('About')),
                    Center(child: Text('Photos')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
=======
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';
import '../constants.dart';
class ProfileScreen extends StatefulWidget {
 const ProfileScreen({super.key});
 @override
 State<ProfileScreen> createState() => _ProfileScreenState();
}
class _ProfileScreenState extends State<ProfileScreen> {
 @override
 Widget build(BuildContext context) {
   return DefaultTabController(
     length: 3,
     child: Scaffold(
       backgroundColor: Colors.white,
       body: SingleChildScrollView(
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Stack(
               clipBehavior: Clip.none,
               children: [
                 Container(
                   height: 200,
                   decoration: BoxDecoration(
                     color: Colors.grey[300],
                     image: const DecorationImage(
                       image: NetworkImage(
                         'https://picsum.photos/id/1018/800/400',
                       ),
                       fit: BoxFit.cover,
                     ),
                   ),
                 ),
                 Positioned(
                   bottom: -50,
                   left: ScreenUtil().setWidth(20),
                   child: Stack(
                     alignment: Alignment.center,
                     children: [
                       const CircleAvatar(
                         radius: 50,
                         backgroundImage: NetworkImage(
                           'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
                         ),
                       ),
                       Positioned(
                         bottom: 0,
                         right: 0,
                         child: CircleAvatar(
                           radius: 15,
                           backgroundColor: Colors.grey[300],
                           child: const Icon(
                             Icons.camera_alt,
                             size: 16,
                             color: Colors.black,
                           ),
                         ),
                       ),
                     ],
                   ),
                 ),
               ],
             ),
             SizedBox(height: ScreenUtil().setHeight(55)),
             Padding(
               padding: EdgeInsets.symmetric(
                 horizontal: ScreenUtil().setWidth(20),
               ),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   CustomText(
                     text: 'Michael Batugo',
                     fontWeight: FontWeight.bold,
                     fontSize: ScreenUtil().setSp(20),
                     color: Colors.black,
                   ),
                   SizedBox(height: ScreenUtil().setHeight(5)),
                   Row(
                     children: [
                       CustomText(
                         text: '2.5K',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.black,
                         fontWeight: FontWeight.bold,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(5)),
                       CustomText(
                         text: 'followers',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.grey,
                         fontWeight: FontWeight.w400,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(5)),
                       Icon(
                         Icons.circle,
                         size: ScreenUtil().setSp(5),
                         color: Colors.grey,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(5)),
                       CustomText(
                         text: '340',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.black,
                         fontWeight: FontWeight.bold,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(5)),
                       CustomText(
                         text: 'following',
                         fontSize: ScreenUtil().setSp(15),
                         color: Colors.grey,
                         fontWeight: FontWeight.w400,
                       ),
                     ],
                   ),
                   SizedBox(height: ScreenUtil().setHeight(10)),
                   Row(
                     children: [
                       CustomButton(
                         buttonName: 'Follow',
                         onPressed: () {},
                       ),
                       SizedBox(width: ScreenUtil().setWidth(10)),
                       CustomButton(
                         buttonName: 'Message',
                         onPressed: () {},
                         buttonType: 'outlined',
                       ),
                     ],
                   ),
                 ],
               ),
             ),
             SizedBox(height: ScreenUtil().setHeight(10)),
             TabBar(
               indicatorColor: FB_PRIMARY,
               tabs: [
                 Tab(
                   child: CustomText(
                     text: 'Posts',
                     fontSize: ScreenUtil().setSp(15),
                     color: Colors.black,
                   ),
                 ),
                 Tab(
                   child: CustomText(
                     text: 'About',
                     fontSize: ScreenUtil().setSp(15),
                     color: Colors.black,
                   ),
                 ),
                 Tab(
                   child: CustomText(
                     text: 'Photos',
                     fontSize: ScreenUtil().setSp(15),
                     color: Colors.black,
                   ),
                 ),
               ],
             ),
             SizedBox(
               height: ScreenUtil().setHeight(2000),
               child: TabBarView(
                 children: [
                   _posts(),
                   _about(),
                   _photos(),
                 ],
               ),
             ),
           ],
         ),
       ),
     ),
   );
 }
 Widget _posts() {
   return Column(
     children: [
       PostCard(
         userName: 'Michael Batugo',
         postContent: 'Kamusta! Building my Facebook UI clone in Flutter.',
         numOfLikes: 120,
         date: 'December 14',
         profileImageUrl:
             'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
       ),
       PostCard(
         userName: 'Michael Batugo',
         postContent: 'Exploring Flutter network images and custom widgets!',
         numOfLikes: 95,
         date: 'December 12',
         imageUrl: 'https://picsum.photos/id/237/600/400',
         profileImageUrl:
             'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
       ),
       PostCard(
         userName: 'Michael Batugo',
         postContent: 'Testing fallback & asset image handling in PostCard.',
         numOfLikes: 84,
         date: 'December 10',
         imageUrl: '',
         profileImageUrl:
             'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
       ),
     ],
   );
 }
 Widget _about() {
   return Column(
     children: [
       CustomInformation(
         name: 'Student Developer',
         post: 'College of Computing and Information Technologies',
         description: 'Mobile Programming • Flutter & Dart',
         imageUrl: 'https://picsum.photos/id/1062/200/200',
         atProfile: true,
       ),
       CustomInformation(
         name: 'Studies at',
         post: 'National University Manila',
         description: 'BS Information Technology (BSIT)',
         icon: Icon(Icons.school, size: ScreenUtil().setSp(26), color: Colors.black),
         atProfile: true,
       ),
       CustomInformation(
         name: 'Lives in',
         post: 'Metro Manila, Philippines',
         description: 'Philippines',
         icon: Icon(Icons.favorite, size: ScreenUtil().setSp(26), color: Colors.red),
         atProfile: true,
       ),
     ],
   );
 }
 Widget _photos() {
   return GridView.count(
     primary: false,
     padding: const EdgeInsets.all(20),
     crossAxisSpacing: 10,
     mainAxisSpacing: 10,
     crossAxisCount: 2,
     children: <Widget>[
       Image.network(
         'https://picsum.photos/id/237/400/400',
         fit: BoxFit.cover,
       ),
       Container(
         padding: const EdgeInsets.all(8),
         color: Colors.teal[100],
         child: Image.network(
           'https://picsum.photos/id/1025/400/400',
           fit: BoxFit.cover,
         ),
       ),
       Container(
         padding: const EdgeInsets.all(8),
         decoration: BoxDecoration(
           color: Colors.teal[200],
           image: const DecorationImage(
             image: NetworkImage(
               'https://picsum.photos/id/1074/400/400',
             ),
             fit: BoxFit.cover,
           ),
         ),
       ),
       Container(
         padding: const EdgeInsets.all(8),
         color: Colors.teal[300],
         child: Image.network(
           'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
           fit: BoxFit.cover,
         ),
       ),
     ],
   );
 }
>>>>>>> 7b76812 (Initial Flutter commit)
}