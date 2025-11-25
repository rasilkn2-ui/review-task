import 'package:hive_flutter/hive_flutter.dart';

part 'models.g.dart';

@HiveType(typeId:0)
class User {
  @HiveField(0)
  final String name;
  
  @HiveField(1)
  final String password;

User({
  required this.name,
  required this.password,
});

}