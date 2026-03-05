import '../models/profile.dart';

List<Profile> profiles = [
  Profile(name: "Jane", age: 24, photos: [
    "assets/images/p1.jpeg",
    "assets/images/p2.jpeg",
    "assets/images/p3.png"
  ], prompts: [
    {"title": "A life goal of mine", "text": "Make every day an occasion"},
    {"title": "Typical Sunday", "text": "Coffee, gym and exploring new places"}
  ]),
  Profile(name: "Jenna", age: 26, photos: [
    "assets/images/p4.jpeg",
    "assets/images/p5.jpg",
    "assets/images/p6.jpg"
  ], prompts: [
    {
      "title": "The key to my heart",
      "text": "Good food and deep conversations"
    },
    {"title": "My real-life superpower", "text": "Finding the best restaurants"}
  ]),
  Profile(name: "Charlotte", age: 22, photos: [
    "assets/images/p7.jpg",
    "assets/images/p8.jpg",
    "assets/images/p9.jpg"
  ], prompts: [
    {"title": "Dating me is like", "text": "An adventure every weekend"},
    {"title": "My dream trip", "text": "Backpacking across Europe"}
  ]),
  Profile(name: "Emma", age: 25, photos: [
    "assets/images/p10.jpg",
    "assets/images/p11.jpg",
    "assets/images/p12.jpg"
  ], prompts: [
    {"title": "Green flags I look for", "text": "Kindness and ambition"},
    {
      "title": "After work you’ll find me",
      "text": "Reading or cooking something new"
    }
  ]),
  Profile(name: "Sophia", age: 23, photos: [
    "assets/images/p13.jpg",
    "assets/images/p14.jpg",
    "assets/images/p15.jpg"
  ], prompts: [
    {"title": "My happy place", "text": "Mountains and sunsets"},
    {"title": "My love language", "text": "Quality time"}
  ])
];
