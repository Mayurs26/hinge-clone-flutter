import 'package:flutter/material.dart';
import '../models/profile.dart';
import 'prompt_card.dart';

class ProfileView extends StatefulWidget {
  final Profile profile;

  const ProfileView({super.key, required this.profile});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  int photoIndex = 0;

  nextPhoto() {
    if (photoIndex < widget.profile.photos.length - 1) {
      setState(() => photoIndex++);
    }
  }

  prevPhoto() {
    if (photoIndex > 0) {
      setState(() => photoIndex--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// PHOTO HEADER

          GestureDetector(
            onTapUp: (details) {
              double width = MediaQuery.of(context).size.width;

              if (details.localPosition.dx < width / 2) {
                prevPhoto();
              } else {
                nextPhoto();
              }
            },
            child: Stack(
              children: [
                Image.asset(widget.profile.photos[photoIndex],
                    height: 450, width: double.infinity, fit: BoxFit.cover),

                /// GRADIENT

                Container(
                    height: 450,
                    decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [Colors.transparent, Colors.black54],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter))),

                /// NAME

                Positioned(
                    bottom: 20,
                    left: 20,
                    child: Text("${widget.profile.name}, ${widget.profile.age}",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold)))
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// PROMPTS

          ...widget.profile.prompts
              .map((p) => PromptCard(title: p["title"]!, text: p["text"]!)),

          const SizedBox(height: 20),

          /// MORE PHOTOS

          Image.asset(widget.profile.photos[1]),

          const SizedBox(height: 10),

          Image.asset(widget.profile.photos[2]),

          const SizedBox(height: 120)
        ],
      ),
    );
  }
}
