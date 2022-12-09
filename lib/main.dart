import 'package:crew_screen/userDialog.dart';
import 'package:flutter/material.dart';

import 'models/member.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CrewScreen(),
      title: 'Equipaggio',
    );
  }
}

class CrewScreen extends StatefulWidget {
  const CrewScreen({Key? key}) : super(key: key);

  @override
  State<CrewScreen> createState() => _CrewScreenState();
}

class _CrewScreenState extends State<CrewScreen> {
  @override
  Widget build(BuildContext context) {
    void showUserDialog() {
      showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
            content: AddUser(),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          );
        },
      );
    }

    List<User> userList = [];

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: showUserDialog,
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text('Lista Equipaggio'),
      ),
      body: Container(
        child: ListView.builder(
          itemBuilder: (ctx, index) {
            return Card(
              child: ListTile(
                title: Text(
                  userList[index].username,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.indigo,
                  ),
                ),
                subtitle: Text(
                  userList[index].birth,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.indigo,
                  ),
                ),
                trailing: Text(
                userList[index].gender,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.indigo,
                ),
              ),

              ),
            );
          },
          itemCount: userList.length,
        ),
      ),
    );
  }
}
