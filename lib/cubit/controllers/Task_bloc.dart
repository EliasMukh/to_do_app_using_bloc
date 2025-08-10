import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:to_do_app_using_bloc/cubit/controllers/task_event.dart';
import 'package:to_do_app_using_bloc/models/task_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
part 'task_bloc_state.dart';

class Taskbloc extends Bloc<TaskEvent, TaskState> {
  Taskbloc() : super(TaskInitial()) {
    on<AddTaskEvent>(_AddTask);

    // (event, emit) {
    //       final model = TaskModel(
    //         id: Uuid().v4(),
    //         title: event.title,
    //         isCompleted: false,
    //       );
    //       emit(UpdateTask([...state.tasksList, model]));
    //     }

    on<RemoveTaskEvent>((event, emit) {
      final List<TaskModel> newList =
          state.tasksList.where((task) => task.id != event.id).toList();
      emit(UpdateTask(newList));
    });
    on<ToggleTaskEvent>((event, emit) {
      final List<TaskModel> newList =
          state.tasksList.map((task) {
            return task.id == event.id
                ? task.copyWith(isCompleted: !task.isCompleted)
                : task;
          }).toList();
      emit(UpdateTask(newList));
    });
  }

  ///////////////////////////////////////////////////addTask(String title) {}

  /////////////////////////////////////////////////removeTask(String id) {}

  ////////////////////////////////////////////////////////////toggleTask(String id) {}

  FutureOr<void> _AddTask(AddTaskEvent event, Emitter<TaskState> emit) {
    final model = TaskModel(
      id: Uuid().v4(),
      title: event.title,
      isCompleted: false,
    );
    emit(UpdateTask([...state.tasksList, model]));
  }
}
