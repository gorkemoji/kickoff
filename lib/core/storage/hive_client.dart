import 'package:hive_ce/hive.dart';

class HiveClient {
  static Future<Box<dynamic>> getBox(String boxName) async {
    if (Hive.isBoxOpen(boxName)) return Hive.box<dynamic>(boxName);
    return await Hive.openBox<dynamic>(boxName);
  }
}