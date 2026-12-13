import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:luamris_ui/luamris_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'pages/login_page.dart';
import 'services/theme_service.dart';

void main() {
  runApp(const PhotstattApp());
}

/// 应用根组件。
///
/// 主题全部由 [McThemeData] 统一生成：[McThemeData.materialTheme] 会自动
/// 配置 ColorScheme、AppBar、Card、InputDecoration 等组件主题，并注册
/// [McColors] 扩展，因此任何页面都可以通过 `context.mc.xxx` 取到设计 Token。
class PhotstattApp extends StatefulWidget {
  const PhotstattApp({super.key});
  @override
  State<PhotstattApp> createState() => _PhotstattAppState();
}

class _PhotstattAppState extends State<PhotstattApp> {

  @override
  Widget build(BuildContext context) {
    return
      ValueListenableBuilder(
        valueListenable: ThemeService.mode,
        builder: (context, currentMode, _) {
          return MaterialApp(
          title: 'Photstatt',
          debugShowCheckedModeBanner: false,
          themeMode: currentMode,
          theme: McThemeData.materialTheme(McColors.light),
          darkTheme: McThemeData.materialTheme(McColors.dark),
          home: LoginPage(),
              );
        }
      );
  }
}

