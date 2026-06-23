import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist_app/taskcontroller.dart';

class Home extends StatelessWidget {
  TextEditingController taskcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();

  Home({super.key});

  @override
  Widget build(BuildContext context) {
    final tododata = context.watch<Taskcontroller>();
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "TO DO LIST",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 251, 250, 248),
            ),
          ),
        ),
        backgroundColor: Colors.black,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("ADD TASKS"),
                content: Form(
                  key: formkey,
                  child: Column(mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        validator: (value) {
                           if (value == null || value.isEmpty) {
                            return "task is required ";
                          } else {
                            return null;
                          }
                        },
                        controller: taskcontroller,
                        decoration: InputDecoration(
                          labelText: "add your task",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (formkey.currentState!.validate()) {
                            context.read<Taskcontroller>().addtodo(
                              taskcontroller.text,
                              
                            );
                            Navigator.pop(context);
                            taskcontroller.clear();
                          }
                        },

                        child: Text("submit"),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      taskcontroller.clear();
                    },
                    child: Text("close",),
                  ),
                ],
              );
            },
          );
        },
        backgroundColor: Colors.black,
        label: Icon(Icons.add,color: Colors.white,),
      ),
      body: ListView.builder(
        itemCount: tododata.tasklist.length,

        itemBuilder: (context, index) {
          return ListTile(
            leading: Checkbox(
              value: tododata.tasklist[index].is_completed,
              onChanged: (value) {
                context.read<Taskcontroller>().competetodo(
                  tododata.tasklist[index],
                );
              },
            ),
            title: Text(
              tododata.tasklist[index].title,
              style: TextStyle(
                decoration: tododata.tasklist[index].is_completed
                    ? TextDecoration.lineThrough
                    : null,
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                context.read<Taskcontroller>().deletetodo(
                  tododata.tasklist[index],
                );
              },
              icon: Icon(Icons.delete),
            ),
          );
        },
      ),
    );
  }
}
