import '../services/todo_service.dart';
import '../models/todo.dart';
import 'login_page.dart';

import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:luamris_ui/luamris_ui.dart';
import '../services/theme_service.dart';


class TodoHomePage extends StatefulWidget {
  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {
  //待办
  int currentIndex = 0; // 0 = 「待办」页，1 = 「我的」页

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(currentIndex == 0 ? "待办" : "我的")),

      body: currentIndex == 0 ? _buildTodoList() : _buildProfile(),

      floatingActionButton: currentIndex == 0
          ? FloatingActionButton(onPressed: _addTodo, child: Icon(Icons.add))
          : null,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.check_box), label: '待办'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: '我的'),
        ],
      ),
    );
  }

  Widget _buildTodoList() {
    int total = TodoService.todos.length;
    int done = TodoService.todos.where((t) => t.done).length;
    double progress = total == 0 ? 0.0 : done / total;

    return Column(
      children: [
        Text("已完成 $done / $total (${(progress * 100).round()}%)"),
        LinearProgressIndicator(
          value: progress,
          minHeight: 6,
          color: Colors.blue,
          backgroundColor: Colors.grey.shade300,
        ),
        Expanded(
          child: ListView(
            children: [
              for (final t in TodoService.todos)
                Dismissible(
                  key: ValueKey(t),
                  onDismissed: (_) {
                    setState(() {
                      TodoService.remove(t);
                    });
                  },

                  child: ListTile(
                    onTap: () {
                      setState(() {
                        TodoService.toggle(t);
                      });
                    },
                    title: Text(
                      t.title,
                      style: TextStyle(
                        color: t.done ? Colors.grey : null,
                        decoration: t.done ? TextDecoration.lineThrough : null,
                      ), //待办文本变化
                    ),
                    leading: Icon(
                      t.done
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: t.done ? Colors.blue : Colors.grey,
                    ), //添加按钮
                    trailing: IconButton(
                      icon: Icon(Icons.edit_outlined),
                      onPressed: () => _editTodo(t),
                    ), //编辑按钮
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfile() {
    int total = TodoService.todos.length;
    int done = TodoService.todos.where((t) => t.done).length;
    final m = context.mc;
    final isDark = m.brightness == Brightness.dark;

    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Icon(CupertinoIcons.person_circle_fill, size: 44, color: m.primary),
            SizedBox(width: 12),
            Text(AuthService.currentUser, style: m.textTitle),
          ],
        ),
        SizedBox(height: 16),
        McCard.grouped(
          child: Column(
            children: [
              McListTile(
                leading: Icon(
                  CupertinoIcons.checkmark_circle,
                  color: m.primary,
                ),
                title: Text("已完成"),
                subtitle: Text("$done"),
              ),
              McListTile(
                leading: Icon(CupertinoIcons.clock, color: m.primary),
                title: Text("未完成"),
                subtitle: Text("${total - done}"),
              ),
              McListTile(
                leading: isDark
                    ? Icon(CupertinoIcons.moon_fill, color: m.primary)
                    : Icon(CupertinoIcons.sun_max_fill, color: m.primary),
                title: Text("主题"),
                subtitle: Text(isDark ? "暗色" : "亮色"),
                showChevron: true,
                onTap: () => ThemeService.toggle(isDark),
              ),
            ],
          ),
        ),
        SizedBox(height: 24),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("当前账号: ${AuthService.currentUser}"),
            SizedBox(height: 16),
            McButton.secondary(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                );
              },

              child: Text("退出登录"),
            ),
          ],
        ),
      ],
    );
  }

  void _addTodo() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('待办'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(hintText: "请输入内容"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text("取消"),
            ),
            TextButton(
              onPressed: () {
                final input = controller.text.trim();

                if (input.isNotEmpty) {
                  setState(() {
                    TodoService.add(input);
                  });
                }
                Navigator.pop(dialogContext);
              },
              child: Text("确定"),
            ),
          ],
        );
      },
    );
  } //添加待办

  void _editTodo(Todo t) {
    final controller = TextEditingController(text: t.title);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('编辑待办'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(hintText: "请输入内容"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text("取消"),
            ),
            TextButton(
              onPressed: () {
                final input = controller.text.trim();

                if (input.isNotEmpty) {
                  setState(() {
                    TodoService.edit(t, input);
                  });
                }
                Navigator.pop(dialogContext);
              },
              child: Text("确定"),
            ),
          ],
        );
      },
    );
  } //编辑待办
}
