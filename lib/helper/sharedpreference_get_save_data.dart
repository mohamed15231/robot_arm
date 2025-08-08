import 'cache_helper.dart';

class SharedPreferenceGetData {
  static Future<void> saveMotor1(double motor1) async {
    CacheHelper.saveData(key: "saveMotor1", value: motor1);
  }

  static double? getMotor1 ()  {
    return  CacheHelper.getData(key: "saveMotor1", );
  }

  static Future<void> saveMotor2(double motor2) async {
    CacheHelper.saveData(key: "saveMotor2", value: motor2);
  }

  static double? getMotor2 ()  {
    return  CacheHelper.getData(key: "saveMotor2", );
  }

  static Future<void> saveMotor3(double motor3) async {
    CacheHelper.saveData(key: "saveMotor3", value: motor3);
  }

  static double? getMotor3 ()  {
    return  CacheHelper.getData(key: "saveMotor3", );
  }

  static Future<void> saveMotor4(double motor4) async {
    CacheHelper.saveData(key: "saveMotor4", value: motor4);
  }

  static double? getMotor4 ()  {
    return  CacheHelper.getData(key: "saveMotor4", );
  }

  static Future<void> saveMotor5(double motor5) async {
    CacheHelper.saveData(key: "saveMotor5", value: motor5);
  }

  static double? getMotor5 ()  {
    return  CacheHelper.getData(key: "saveMotor5", );
  }

  static Future<void> saveMotor6(double motor6) async {
    CacheHelper.saveData(key: "saveMotor6", value: motor6);
  }

  static double? getMotor6 ()  {
    return  CacheHelper.getData(key: "saveMotor6", );
  }





}