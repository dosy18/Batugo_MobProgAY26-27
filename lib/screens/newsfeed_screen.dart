import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// Enhancement 1: every post has its own likes, date, and image or none
class PostData {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;

  const PostData({
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
  });
}

// 10 posts
const List<PostData> posts = [
  PostData(
    userName: 'Michael Batugo',
    postContent: 'Kamusta',
    date: 'October 11',
    numOfLikes: 100,
  ),
  PostData(
    userName: 'Roben Juanatas',
    postContent: 'Kicking off the holiday season with ICpEP-NCR!',
    date: 'December 2',
    numOfLikes: 200,
    hasImage: true,
  ),
  PostData(
    userName: 'Lebron jahamas',
    postContent: 'Coffee and code this morning.',
    date: 'November 28',
    numOfLikes: 45,
  ),
  PostData(
    userName: 'Justin nabunturan',
    postContent: 'Beautiful sunset at the beach today!',
    date: 'November 25',
    numOfLikes: 320,
    hasImage: true,
  ),
  PostData(
    userName: 'Gab Cruz',
    postContent: 'Finally finished my Flutter project.',
    date: 'November 20',
    numOfLikes: 87,
  ),
  PostData(
    userName: 'Carl constantino',
    postContent: 'Throwback to our team building last year.',
    date: 'November 15',
    numOfLikes: 150,
    hasImage: true,
  ),
  PostData(
    userName: 'James Catolos',
    postContent: 'Happy birthday to my best friend!',
    date: 'November 10',
    numOfLikes: 240,
  ),
  PostData(
    userName: 'Hev abi',
    postContent: 'New desk setup is finally complete.',
    date: 'November 5',
    numOfLikes: 98,
    hasImage: true,
  ),
  PostData(
    userName: 'Uncle dags',
    postContent: 'Study session at the library. Wish me luck!',
    date: 'October 30',
    numOfLikes: 62,
  ),
  PostData(
    userName: 'Cong Tv',
    postContent: 'Weekend hike with the barkada.',
    date: 'October 22',
    numOfLikes: 175,
    hasImage: true,
  ),
];

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          date: post.date,
          hasImage: post.hasImage,
        );
      },
    );
  }
}