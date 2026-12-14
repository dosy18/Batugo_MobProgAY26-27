import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return ListView(
      children: const [
        PostCard(
          userName: 'Michael Batugo',
          postContent: 'Kamusta',
          numOfLikes: 1000,
          date: 'October 11',
        ),
        PostCard(
          userName: 'Roben Juanatas',
          postContent: 'Kicking off the holiday season with ICpEP-NCR!',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 2',
        ),
      ],
    );
  }
}
=======
    final List<Map<String, dynamic>> posts = [
      {
        "name": "Michael Batugo",
        "date": "December 1",
        "content": "Kamusta everyone!",
        "likes": 100,
        "image": false,
      },
      {
        "name": "Hev Abi",
        "date": "December 2",
        "content": "Kicking off the holiday season with ICpEP-NCR!",
        "likes": 85,
        "image": true,
      },
      {
        "name": "Gab Cruz",
        "date": "December 3",
        "content": "Flutter is awesome.",
        "likes": 54,
        "image": false,
      },
      {
        "name": "James Catolos",
        "date": "December 4",
        "content": "Good morning!",
        "likes": 120,
        "image": true,
      },
      {
        "name": "Carl Constantino",
        "date": "December 5",
        "content": "Having fun coding today.",
        "likes": 72,
        "image": false,
      },
      {
        "name": "Iori Quintanar",
        "date": "December 6",
        "content": "Study hard, dream big.",
        "likes": 44,
        "image": true,
      },
      {
        "name": "Jireh Lim",
        "date": "December 7",
        "content": "Happy weekend everyone!",
        "likes": 91,
        "image": false,
      },
      {
        "name": "Lebron Jahamas",
        "date": "December 8",
        "content": "UI design practice.",
        "likes": 66,
        "image": true,
      },
      {
        "name": "Kevin Quiambao",
        "date": "December 9",
        "content": "Learning Dart today.",
        "likes": 39,
        "image": false,
      },
      {
        "name": "Paul Georges",
        "date": "December 10",
        "content": "Final activity completed!",
        "likes": 200,
        "image": true,
      },
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post["name"] as String,
          date: post["date"] as String,
          postContent: post["content"] as String,
          numOfLikes: post["likes"] as int,
          imageUrl: post["image"] as bool
              ? 'https://picsum.photos/id/${237 + index}/600/400'
              : '',
          profileImageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
        );
      },
    );
  }
}
>>>>>>> 7b76812 (Initial Flutter commit)
