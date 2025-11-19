import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hello/screens/add_page.dart';
import 'package:hello/service/todo_service.dart';
import 'package:http/http.dart' as http;

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  bool isLoading = true;
  List items = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Todo List')),

      body: Visibility(
        visible: isLoading,
        child: Center(child: CircularProgressIndicator()),
        replacement: RefreshIndicator(
          onRefresh: fetchData,
          child: Visibility(
            visible: items.isNotEmpty,
            replacement: Center(
              child: Text("No Todo",
              style: Theme.of(context).textTheme.headlineMedium,),

            ),
            child: ListView.builder(
              itemCount: items.length,
              padding: EdgeInsets.all(8),
              itemBuilder: (context, index) {
                final item = items[index];
                final id = item['id'].toString();

                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(item['name'] ?? 'No name'),
                    subtitle: Text(item['email'] ?? ''),
                    trailing: PopupMenuButton(
                      onSelected: (value) {
                        if (value == 'edit') {
                          navigateToEditPage(item);
                        } else if (value == 'delete') {
                          deleteById(id);
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          child: Text("Edit"),
                          value: 'edit',
                        ),
                        PopupMenuItem(
                          child: Text("Delete"),
                          value: 'delete',
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),



          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: navigateToAddPage,
        label: Text('Add Todo'),
      ),
    );
  }

  Future<void> navigateToAddPage() async{
    final route = MaterialPageRoute(builder: (context) => AddTodoPage());
    await Navigator.push(context, route);
    setState(() {
      isLoading=true;
    });
    fetchData();

  }
  Future<void> navigateToEditPage(Map item) async{
    final route = MaterialPageRoute(builder: (context) => AddTodoPage(todo: item));
    await Navigator.push(context, route);
    setState(() {
      isLoading=true;
    });
    fetchData();
  }

  Future<void> deleteById(String id) async{
    final isSuccess = await TodoService.deleteById(id);
    if(isSuccess){
      final filtered = items.where((element)=> element['id'] != id).toList();
      setState(() {
        items = filtered;
      });
    }else{
      showSuccessMessage('Error Deleting note');
    }
  }

  Future<void> fetchData() async {
    final response = await TodoService.fetchTodos();
    if (response != null ) {
      setState(() {
        items = response;
      });
    } else {
      showSuccessMessage('Something went wrong');
    }
    setState(() {
      isLoading = false;
    });
  }

  void showSuccessMessage(String message){
    final snackBar=SnackBar(content: Text(message));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
