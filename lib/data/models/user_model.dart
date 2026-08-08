class UserModel {
  final String id;
  final String name;
  final String handle;
  final String avatarUrl;
  final String bannerUrl;
  final String title; // e.g. "PhD Candidate — Quantum Computing"
  final String institution;
  final String bio;
  final bool verified;
  final int followers;
  final int following;
  final int publications;
  final int citations;
  final List<String> interests;
  final List<String> skills;

  const UserModel({
    required this.id,
    required this.name,
    required this.handle,
    required this.avatarUrl,
    required this.bannerUrl,
    required this.title,
    required this.institution,
    required this.bio,
    this.verified = false,
    this.followers = 0,
    this.following = 0,
    this.publications = 0,
    this.citations = 0,
    this.interests = const [],
    this.skills = const [],
  });
}
