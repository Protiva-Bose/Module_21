import 'package:flutter/material.dart';
import 'package:module_t_oo/view_models/task/delete_task_viewmodel.dart';
import 'package:module_t_oo/views/home/profile_details.dart';
import 'package:provider/provider.dart';
import '../../data/models/task/get_task_model.dart';
import '../../view_models/task/get_task_viewmodel.dart';
import '../../view_models/task/update_test_viewmodel.dart';
import 'create_task_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _selectedBottomIndex = 0;
  int tabIndex = 0;

  final List<String> _tabTitles = ['New', 'Completed', 'Cancelled'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final vm = context.read<TaskViewModel>();
    await vm.fetchTasksByStatus(_tabTitles[0]);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        bottom: TabBar(
          controller: _tabController,
          tabs: _tabTitles.map((title) => Tab(text: title)).toList(),
          onTap: (index) async {
            tabIndex = index;
            final status = _tabTitles[index];
            await context.read<TaskViewModel>().fetchTasksByStatus(status);
          },
        ),
      ),
      body: Consumer<TaskViewModel>(
        builder: (context, vm, child) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error, color: Colors.red, size: 48),
                  const SizedBox(height: 16),
                  Text(vm.errorMessage!, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => _loadInitialData(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return TabBarView(
            controller: _tabController,
            children: [
              _buildTaskList(vm.newTasks),
              _buildTaskList(vm.completedTasks),
              _buildTaskList(vm.cancelledTasks),
            ],
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedBottomIndex,
        onTap: (index) {
          setState(() => _selectedBottomIndex = index);

          if (index == 0) {
            Navigator.of(context)
                .push(
              MaterialPageRoute(
                builder: (_) => const ProfileDetails(),
              ),
            )
                .then((_) {
              final currentTab = _tabTitles[_tabController.index];
              context.read<TaskViewModel>().fetchTasksByStatus(currentTab);
            });
          }
          else if(index == 1){
            Navigator.of(context)
                .push(
              MaterialPageRoute(
                builder: (_) => const CreateTaskScreen(),
              ),
            )
                .then((_) {
              final currentTab = _tabTitles[_tabController.index];
              context.read<TaskViewModel>().fetchTasksByStatus(currentTab);
            });
          }
        },
        items:  [
          BottomNavigationBarItem(icon: Icon(Icons.face,size: 50,color: Colors.blueAccent.shade700,), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.add,size: 50,color: Colors.blueAccent.shade700,), label: 'Add'),
        ],
      ),
    );
  }

  Widget _buildTaskList(List<Task> tasks) {
    if (tasks.isEmpty) {
      return const Center(child: Text('No tasks'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            title: Text(task.title,
                style:
                const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
            subtitle: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.description, style: const TextStyle(fontSize: 20)),
                    const SizedBox(height: 4),
                    Text('Status: ${task.status}',
                        style: TextStyle(
                            fontSize: 15, color: Colors.grey.shade700)),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    // 🗑 Delete Button
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Confirm Delete'),
                            content: const Text(
                                'Are you sure you want to delete this task?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Cancel'),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red),
                                onPressed: () async {
                                  final success = await context
                                      .read<DeleteTaskViewmodel>()
                                      .deleteTask(task.id);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(success
                                          ? "Task deleted"
                                          : "Failed to delete task"),
                                    ),
                                  );
                                  if (success) {
                                    final status = _tabTitles[tabIndex];
                                    await context
                                        .read<TaskViewModel>()
                                        .fetchTasksByStatus(status);
                                  }
                                  Navigator.pop(context);
                                },
                                child: const Text('Delete'),
                              ),
                            ],
                          ),
                        );
                      },
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.red.shade100,
                        ),
                        child: const Icon(
                          Icons.delete_forever_outlined,
                          color: Colors.red,
                          size: 35,
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    GestureDetector(
                      onTap: () async {
                        final selectedStatus = await showDialog<String>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Select Status'),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Consumer<UpdateTaskViewModel>(
                                  builder: (context, updateTaskVM, child) => ListTile(
                                    leading: const Icon(Icons.fiber_new, color: Colors.green),
                                    title: const Text('New'),
                                    onTap: () async {
                                      Navigator.pop(context, 'New');
                                      final success = await updateTaskVM.updateTask(task.id, 'New');
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            success ? "Task Updated Successfully" : "Failed to Update Task",
                                          ),
                                          backgroundColor: success ? Colors.green : Colors.red,
                                        ),
                                      );
                                      if (success) {
                                        final status = _tabTitles[tabIndex];
                                        await context.read<TaskViewModel>().fetchTasksByStatus(status);
                                      }
                                    },
                                  ),
                                ),
                                Consumer<UpdateTaskViewModel>(
                                  builder: (context, updateTaskVM, child) => ListTile(
                                    leading: const Icon(Icons.check_circle, color: Colors.blue),
                                    title: const Text('Completed'),
                                    onTap: () async {
                                      Navigator.pop(context, 'Completed');
                                      final success = await updateTaskVM.updateTask(task.id, 'Completed');
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            success ? "Task Updated Successfully" : "Failed to Update Task",
                                          ),
                                          backgroundColor: success ? Colors.green : Colors.red,
                                        ),
                                      );
                                      if (success) {
                                        final status = _tabTitles[tabIndex];
                                        await context.read<TaskViewModel>().fetchTasksByStatus(status);
                                      }
                                    },
                                  ),
                                ),
                                Consumer<UpdateTaskViewModel>(
                                  builder: (context, updateTaskVM, child) => ListTile(
                                    leading: const Icon(Icons.cancel, color: Colors.redAccent),
                                    title: const Text('Cancelled'),
                                    onTap: () async {
                                      Navigator.pop(context, 'Cancelled');
                                      final success = await updateTaskVM.updateTask(task.id, 'Cancelled');
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            success ? "Task Updated Successfully" : "Failed to Update Task",
                                          ),
                                          backgroundColor: success ? Colors.green : Colors.red,
                                        ),
                                      );
                                      if (success) {
                                        final status = _tabTitles[tabIndex];
                                        await context.read<TaskViewModel>().fetchTasksByStatus(status);
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.blue.shade100,
                        ),
                        child: const Icon(
                          Icons.edit,
                          color: Colors.blue,
                          size: 35,
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
