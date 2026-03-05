class Profile {
  final String name;
  final int age;
  final List<String> photos;
  final List<Map<String, String>> prompts;

  Profile(
      {required this.name,
      required this.age,
      required this.photos,
      required this.prompts});
}
