import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app_using_bloc/cubit/controllers/Task_bloc.dart';
import 'package:to_do_app_using_bloc/cubit/controllers/task_event.dart';
import 'package:to_do_app_using_bloc/models/task_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: BlocProvider(
        create: (context) => Taskbloc(),
        child: BlocBuilder<Taskbloc, TaskState>(
          builder: (context, state) {
            return Column(
              children: [
                TextField(
                  controller: controller,
                  decoration: InputDecoration(hintText: 'Enter a task'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (controller.text.isEmpty) return;
                    context.read<Taskbloc>().add(AddTaskEvent(controller.text));
                    controller.clear();
                  },
                  child: Text('Add Task'),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.tasksList.length,
                    itemBuilder: (buildercontext, int index) {
                      return ListTile(
                        title: Text(state.tasksList[index].title),
                        leading: Checkbox(
                          value: state.tasksList[index].isCompleted,
                          onChanged: (value) {
                            context.read<Taskbloc>().add(
                              ToggleTaskEvent(state.tasksList[index].id),
                            );
                          },
                        ),
                        trailing: IconButton(
                          onPressed: () {
                            context.read<Taskbloc>().add(
                              RemoveTaskEvent(state.tasksList[index].id),
                            );
                          },
                          icon: const Icon(Icons.delete),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
