import 'package:flutter/material.dart';
import 'package:my_guido/controller/TagController.dart';

class TagScreen extends StatelessWidget {
  static const String tagScreenId = '/tag_screen';
  TagController tagController = TagController();
  String token = 'eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJlaWxlZW4iLCJhdWRpZW5jZSI6ImF1ZGllbmNlIiwicm9sZXMiOlsiUk9MRV9VU0VSIl0sImlzRW5hYmxlZCI6dHJ1ZSwiZXhwIjoxNjU0ODcyMjg1LCJpYXQiOjE2NTQ4NjUwODU4NDh9.h4hKSAdKYrCu_3b0Q2_S9n38S-SktcTM7TdeYRyTmIY';

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
          child: Column(
            children: [
              ElevatedButton(
                  onPressed:  () {
                    tagController.getActiveTags(token);
                  },
                  child: Text('Tags')
              )
            ],
          )
      ),
    );
  }
}
