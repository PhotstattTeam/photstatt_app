class AuthService {
  static final Map<String, String> _accounts = {"ljj": "123456"};

  //登录验证
  static bool login(String user, String pass) {
    return user.isNotEmpty && _accounts[user] == pass;
  }

  //注册账号
  static String? register(String user, String pass) {
    if (user.isEmpty || pass.isEmpty) {
      return '账号和密码不能为空';
    }
    if (_accounts.containsKey(user)) {
      return '该账号已存在';
    }
    _accounts[user] = pass;
    return null;
  }
}

