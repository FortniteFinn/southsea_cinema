class UserSettings {
  final String patronNumber;
  final String address;
  final String email;
  final bool receiveNewsletter;

  const UserSettings({
    this.patronNumber = '',
    this.address = '',
    this.email = '',
    this.receiveNewsletter = false,
  });
}
