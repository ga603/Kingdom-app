import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name; // This acts as their unique Username (e.g., "Jack_42")

  @HiveField(2)
  String ageGroup;

  @HiveField(3)
  int totalPoints;

  @HiveField(4)
  String avatarEmoji; // <-- NEW: Holds their chosen character!

  @HiveField(5)
  List<String> picturePassword; // <-- NEW: Holds their 3-emoji secret code!

  UserModel({
    required this.id,
    required this.name,
    required this.ageGroup,
    required this.totalPoints,
    required this.avatarEmoji,
    required this.picturePassword,
  });
}