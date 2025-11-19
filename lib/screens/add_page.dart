import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hello/service/todo_service.dart';
import 'package:http/http.dart' as http;

class AddTodoPage extends StatefulWidget {
  final Map? todo;
  const AddTodoPage({
    super.key,
    this.todo,
  });

  @override
  State<AddTodoPage> createState() => _AddTodoPageState();
}

class _AddTodoPageState extends State<AddTodoPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  bool isEdit=false;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final name = widget.todo;
    if(widget.todo != null){
      isEdit=true;
      final name = widget.todo!['name'];
      final email = widget.todo!['email'];
      nameController.text=name;
      emailController.text=email;

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit? 'Edit Page':'Add Todo'),
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(hintText: 'Name'),),
          SizedBox(height: 20),
          TextField(
            controller: emailController,
            decoration: InputDecoration(hintText: 'Email'),
            keyboardType: TextInputType.multiline,
            minLines: 5,
            maxLines: 8,
          ),
          SizedBox(height: 20),
          ElevatedButton(
              onPressed: isEdit? updateData: submitData,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(isEdit? 'Update':'Submit'),
              ))
        ],
      ),
    );
  }

  Future<void> updateData() async{
    final todo = widget.todo;
    if(todo==null){
      print("You can not update without data");
      return;
    }
    final id= todo['id'].toString();
    final name = nameController.text;
    final email = emailController.text;
    final body = {
      "name": name,
      "email": email
    };

    final isSuccess = await TodoService.updateTodo(id, body);
    if(isSuccess){
      nameController.text='';
      emailController.text='';
      print("Success");
      showSuccessMessage("Success");
    }else{
      print("Failed");
      showSuccessMessage("Failed");
    }


  }

  Future<void> submitData() async{
    final name = nameController.text;
    final email = emailController.text;
    final body = {
      "name": name,
      "email": email
    };

    final isSuccess = await TodoService.addTodo(body);

    if(isSuccess){
      nameController.text='';
      emailController.text='';
      print("Success");
      showSuccessMessage("Success");
    }else{
      print("Failed");
      showSuccessMessage("Failed");
    }
  }

  void showSuccessMessage(String message){
    final snackBar=SnackBar(content: Text(message));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
