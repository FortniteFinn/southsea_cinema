import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/user_settings.dart';

void main() {
  test('UserSettings has default values', () {
    const UserSettings settings = UserSettings();

    expect(settings.patronNumber, isEmpty);
    expect(settings.address, isEmpty);
    expect(settings.email, isEmpty);
    expect(settings.receiveNewsletter, isFalse);
  });

  test('UserSettings stores configured values', () {
    const UserSettings settings = UserSettings(
      patronNumber: '1234',
      address: 'Buckingham Building, Portsmouth',
      email: 'alex@example.com',
      receiveNewsletter: true,
    );

    expect(settings.patronNumber, '1234');
    expect(settings.address, 'Buckingham Building, Portsmouth');
    expect(settings.email, 'alex@example.com');
    expect(settings.receiveNewsletter, isTrue);
  });
}
