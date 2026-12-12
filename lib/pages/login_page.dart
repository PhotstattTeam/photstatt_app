import 'todo_home_page.dart';
import '../services/auth_service.dart';
import 'register_page.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userController = TextEditingController();
  final passController = TextEditingController();
  String errorText = '';

  void _login() {
    final user = userController.text.trim();
    final pass = passController.text.trim();

    if (AuthService.login(user, pass)) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => TodoHomePage()),
      );
    }
    else {
      setState(() {
        errorText = "账号或密码错误";
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("登录")),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: userController,
              decoration: InputDecoration(labelText: '账号'),
            ),
            SizedBox(height: 16),
            TextField(
              controller: passController,
              obscureText: true,
              decoration: InputDecoration(labelText: '密码'),
            ),
            SizedBox(height: 16),
            if (errorText.isNotEmpty)
              Text(errorText, style: TextStyle(color: Colors.red)),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                _login();
              },
              child: Text('登录'),
            ),
            SizedBox(height: 12),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RegisterPage()),
                );
              },
              child: Text('注册'),
            ),
          ],
        ),
      ),
    );
  }
}
