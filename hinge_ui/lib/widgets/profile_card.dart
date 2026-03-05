import 'package:flutter/material.dart';
import '../utils/constants.dart';

class ProfileCard extends StatefulWidget {
  final Profile profile;

  const ProfileCard({super.key, required this.profile});

  @override
  State<ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard> {
  int imageIndex = 0;

  void nextImage() {
    if (imageIndex < widget.profile.images.length - 1) {
      setState(() {
        imageIndex++;
      });
    }
  }

  void previousImage() {
    if (imageIndex > 0) {
      setState(() {
        imageIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: Stack(
        children: [
          /// IMAGE

          GestureDetector(
            onTapUp: (details) {
              double width = MediaQuery.of(context).size.width;

              if (details.localPosition.dx < width / 2) {
                previousImage();
              } else {
                nextImage();
              }
            },
            child: Image.asset(
              widget.profile.images[imageIndex],
              height: 500,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          /// GRADIENT

          Container(
            height: 500,
            decoration: const BoxDecoration(
                gradient: LinearGradient(
                    colors: [Colors.transparent, Colors.black54],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter)),
          ),

          /// PHOTO PROGRESS BARS

          Positioned(
            top: 10,
            left: 10,
            right: 10,
            child: Row(
              children: widget.profile.images.map((e) {
                int index = widget.profile.images.indexOf(e);

                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    height: 4,
                    color: index <= imageIndex ? Colors.white : Colors.white24,
                  ),
                );
              }).toList(),
            ),
          ),

          /// NAME

          Positioned(
            bottom: 30,
            left: 20,
            child: Text(
              "${widget.profile.name}, ${widget.profile.age}",
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
