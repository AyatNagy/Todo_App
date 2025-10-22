import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Box todoBox = Hive.box('todoBox');

  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final tasks = todoBox.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('MyTasks'),
        centerTitle: true,
      ),
      body: tasks.isEmpty
          ? Center(child: Text('No Tasks..'))
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(tasks[index]),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, '/add');
          refresh();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
