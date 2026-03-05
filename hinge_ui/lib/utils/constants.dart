class Profile {
  final String name;
  final int age;
  final List<String> images;
  final String prompt;

  Profile({
    required this.name,
    required this.age,
    required this.images,
    required this.prompt,
  });
}

List<Profile> profiles = [
  Profile(
      name: "Jane",
      age: 24,
      images: [
        "assets/images/p1.jpeg",
        "assets/images/p2.jpeg",
        "assets/images/p3.png"
      ],
      prompt: "Make every day an occasion"),
  Profile(
      name: "Jenna",
      age: 26,
      images: [
        "assets/images/p4.jpeg",
        "assets/images/p5.jpg",
        "assets/images/p6.jpg"
      ],
      prompt: "Travel the world and taste every cuisine"),
  Profile(
      name: "Charlotte",
      age: 22,
      images: [
        "assets/images/p7.jpg",
        "assets/images/p8.jpg",
        "assets/images/p9.jpg"
      ],
      prompt: "Build something meaningful"),
  Profile(
      name: "Emma",
      age: 25,
      images: [
        "assets/images/p10.jpg",
        "assets/images/p11.jpg",
        "assets/images/p12.jpg"
      ],
      prompt: "Learn a new skill every year"),
  Profile(
      name: "Sophia",
      age: 23,
      images: [
        "assets/images/p13.jpg",
        "assets/images/p14.jpg",
        "assets/images/p15.jpg"
      ],
      prompt: "Live life with adventure"),
];
