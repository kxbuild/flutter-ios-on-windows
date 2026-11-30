class Profile {
  Profile({
    required this.name,
    required this.bio,
    this.nickname,
    this.posts = 0,
    this.followers = 0,
    this.following = 0,
  });

  Profile.sample()
    : name = 'Ada Lovelace',
      bio = 'Flutter learner, building my first apps on iPhone',
      nickname = 'ada',
      posts = 12,
      followers = 340,
      following = 87;

  final String name;
  final String bio;
  final String? nickname;
  final int posts;
  final int followers;
  final int following;

  String get handle => '@${nickname ?? name.toLowerCase()}';
}
