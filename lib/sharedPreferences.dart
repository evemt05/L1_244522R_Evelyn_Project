import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert'; // library with json encode decoding functions.

class SharedPreferencesHelper {
  /// Get the dictionary from SharedPreferences.
  ///
  /// If the dictionary does not exist, an empty dictionary will be returned.
  static Future<Map<String, dynamic>> getDictionary(String key) async {
    // Get an instance of SharedPreferences.
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Check if the dictionary exists.
    if (!prefs.containsKey(key)) {
      // If the dictionary does not exist, return an empty dictionary.
      return {};
    }

    // Get the dictionary as JSON string from SharedPreferences.
    String? objjson = prefs.getString(key);

    // Return the dictionary.
    return jsonDecode(objjson!) as Map<String, dynamic>;
  }

  /// Save the dictionary to SharedPreferences.
  static Future<void> saveDictionary(String key,Map<String, dynamic> dictionary) async {
    // Get an instance of SharedPreferences.
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Convert the dictionary to a JSON string.
    String objjson = jsonEncode(dictionary);
    // Save the string list to SharedPreferences.
    prefs.setString(key, objjson);
  }

  // To handle saving and retrieving a single string value
  static Future<String?> getString(String key) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  static Future<bool> saveString(String key, String value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(key, value);
  }
}