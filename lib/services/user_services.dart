import 'package:flutter_playground/db.dart';
import 'package:flutter_playground/models/user_model.dart';

class UserServices {
  final UserModel? state = null;

  static const String userTable = 'john_profile';

  UserModel? get getState {
    return state;
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      await supabase.from(userTable).insert({
        'name': name,
        'email': email,
        'password': password,
      });
    } catch (err) {
      throw Exception("Sign up failed");
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    final user = await getUserViaEmail(email: email);

    if (user == null) {
      throw Exception("Email not found");
    }

    if (user['password'] != password) {
      throw Exception("Password do not matched");
    }
  }

  Future<Map<String, dynamic>?> getUserViaEmail({required String email}) async {
    return supabase
        .from(userTable)
        .select('id, name, nickname, email, gender, birthday, password')
        .eq('email', email)
        .maybeSingle();
  }
}
