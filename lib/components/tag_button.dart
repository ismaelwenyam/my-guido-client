import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../payload/response/TagResponse.dart';

class TagButton extends StatefulWidget {
  late String tagName;
  late int tagId;
  late Function buttonActivatedFunction;


  TagButton({required this.tagName, required this.tagId, required this.buttonActivatedFunction});

  @override
  State<TagButton> createState() => _TagButtonState();
}

class _TagButtonState extends State<TagButton> {
  bool _tagSelected = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        setState((){
          _tagSelected = !_tagSelected;
        });
        widget.buttonActivatedFunction(_tagSelected, widget.tagId);
      },
      child: Container(
        height: 50.0,
        margin: const EdgeInsets.all(8.0),
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
            gradient: _tagSelected ? const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment(0.8, 1),
              colors: <Color>[
                Color(0xff1f005c),
                Color(0xff5b0060),
                Color(0xff870160),
                Color(0xffac255e),
                Color(0xffca485c),
                Color(0xffe16b5c),
                Color(0xfff39060),
                Color(0xffffb56b),
              ], // Gradient from https://learnui.design/tools/gradient-generator.html
              tileMode: TileMode.mirror,
            ) : const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment(0.8, 1),
              colors: <Color>[
                Color(0x1C1C1C),
                Color(0x1C1C1C),
              ], // Gradient from https://learnui.design/tools/gradient-generator.html
              tileMode: TileMode.mirror,
            ),
            color: _tagSelected ? Colors.blue : Colors.white,
            border: Border.all(
                color: Colors.white
            ),
          borderRadius: BorderRadius.circular(20.0)
        ),
        child: Center(
            child: Text(widget.tagName,
              style: GoogleFonts.actor(
                color: Colors.white
              ),
            )
        ),
      ),
    );

  }

  bool isButtonSelected () {
    return _tagSelected;
  }

}