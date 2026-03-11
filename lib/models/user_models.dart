class User {
  String username;
  String password;
  String nama;

  User({required this.username, required this.password, required this.nama});
}

List<User> allUsers = [
  // Ganti '011' dengan 3 digit terakhir NIM aslimu
  User(username: 'cendikia', password: '011', nama: 'Cendikia Permata D'),
];
