import 'package:flutter_test/flutter_test.dart';
import 'package:servicehub/models/user_model.dart';

void main() {
  test('User parsing from JSON sets correct role', () {
    final json = {
      'id': '123',
      'email': 'test@example.com',
      'role': 'WORKER',
      'fullName': 'John Doe'
    };
    final user = User.fromJson(json);
    expect(user.role, UserRole.WORKER);
    expect(user.fullName, 'John Doe');
  });
}
