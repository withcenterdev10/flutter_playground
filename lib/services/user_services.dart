import 'package:flutter/material.dart';
import 'package:flutter_playground/db.dart';
import 'package:flutter_playground/models/user_model.dart';

class UserServices with ChangeNotifier {
  UserModel? state;
  bool loading = false;

  bool get isLoading {
    return loading;
  }

  UserModel? get getState {
    return state;
  }

  void _setLoading(bool newLoading) {
    loading = newLoading;
    notifyListeners();
  }

  void _setUser(UserModel newUser) {
    state = newUser;
    notifyListeners();
  }

  static const String userTable = 'john_profile';

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);
      await supabase.from(userTable).insert({
        'name': name,
        'email': email,
        'password': password,
      });
    } catch (err) {
      throw Exception("Sign up failed");
    } finally {
      _setLoading(false);
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    _setLoading(true);
    final user = await getUserViaEmail(email: email);

    if (user == null) {
      throw Exception("Email not found");
    }

    if (user['password'] != password) {
      throw Exception("Password do not matched");
    }
    _setLoading(false);
  }

  Future<Map<String, dynamic>?> getUserViaEmail({required String email}) async {
    return supabase
        .from(userTable)
        .select('id, name, nickname, email, gender, birthday, password')
        .eq('email', email)
        .maybeSingle();
  }
}
