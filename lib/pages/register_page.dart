import '../services/auth_service.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends StatefulWidget {
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final userController = TextEditingController();
  final passController = TextEditingController();
  final confirmPassController = TextEditingController();
  String errorText = '';

  void _register() {
    final user = userController.text.trim();
    final pass = passController.text.trim();
    final confirmPass = confirmPassController.text.trim();
    if (pass != confirmPass) {
      setState(() {
        errorText = '两次密码不一致';
      });
      return;
    }

    final error = AuthService.register(user, pass);
    if (error == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('注册成功')),
      );
      Navigator.pop(context);
    } else {
      setState(() {
        errorText = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("注册账号")),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: userController,
              decoration: InputDecoration(labelText: '新账号'),
            ),
            SizedBox(height: 16),
            TextField(
              controller: passController,
              obscureText: true,
              decoration: InputDecoration(labelText: '新密码'),
            ),
            SizedBox(height: 16),
            TextField(
              controller: confirmPassController,
              obscureText: true,
              decoration: InputDecoration(labelText: '确认密码'),
            ),
            SizedBox(height: 16),
            if (errorText.isNotEmpty)
              Text(errorText, style: TextStyle(color: Colors.red)),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _register,
              child: Text('完成注册'),
            ),
          ],
        ),
      ),
    );
  }
}