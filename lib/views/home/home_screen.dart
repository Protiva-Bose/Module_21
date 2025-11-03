import 'package:animations/animations.dart';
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
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 90,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'My Tasks',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.blueAccent,
          unselectedLabelColor: Colors.grey,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          indicatorColor: Colors.blueAccent,
          indicatorWeight: 3,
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
                  const Icon(Icons.error_outline, color: Colors.red, size: 64),
                  const SizedBox(height: 16),
                  Text(
                    vm.errorMessage!,
                    style: const TextStyle(fontSize: 18, color: Colors.black87),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: _loadInitialData,
                    icon: const Icon(Icons.refresh),
                    label: const Text(
                      'Retry',
                      style: TextStyle(fontSize: 16),
                    ),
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
      bottomNavigationBar: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: Colors.grey,
          currentIndex: _selectedBottomIndex,
          onTap: (index) {
            setState(() => _selectedBottomIndex = index);

            if (index == 0) {
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const ProfileDetails()))
                  .then((_) {
                final currentTab = _tabTitles[_tabController.index];
                context.read<TaskViewModel>().fetchTasksByStatus(currentTab);
              });
            } else if (index == 1) {
              Navigator.of(context)
                  .push(
                MaterialPageRoute(builder: (_) => const CreateTaskScreen()),
              )
                  .then((_) {
                final currentTab = _tabTitles[_tabController.index];
                context.read<TaskViewModel>().fetchTasksByStatus(currentTab);
              });
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded, size: 32),
              label: 'Profile',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_rounded, size: 36),
              label: 'Add',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskList(List<Task> tasks) {
    if (tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.task_alt_outlined,
                color: Colors.grey.shade400, size: 100),
            const SizedBox(height: 20),
            const Text(
              'No tasks found',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return OpenContainer(
          closedElevation: 10,
          closedShape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          transitionDuration: const Duration(milliseconds: 600),
          closedColor: Colors.white,
          closedBuilder: (context, openContainer) => AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            margin: const EdgeInsets.symmetric(vertical: 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blueAccent.shade100.withOpacity(0.2),
                  Colors.white,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(4),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.task_outlined,
                    size: 38, color: Colors.blueAccent),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        task.description,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: _statusColor(task.status).withOpacity(0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              task.status,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: _statusColor(task.status),
                              ),
                            ),
                          ),
                          const Spacer(),
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              color: Colors.red.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: IconButton(
                                icon: const Icon(Icons.delete_forever_rounded,
                                    color: Colors.redAccent, size: 30),
                                onPressed: () {
                                  _confirmDelete(task);
                                },
                              ),
                            ),
                          ),
                          SizedBox(width: 15,),
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              color: Colors.blue.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.edit_note_rounded,
                                  color: Colors.blueAccent, size: 40),
                              onPressed: () {
                                _showStatusDialog(task);
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          openBuilder: (context, _) => Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 1,
              title: const Text(
                'Task Details',
                style: TextStyle(color: Colors.black),
              ),
              iconTheme: const IconThemeData(color: Colors.black),
            ),
            body: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title,
                      style:
                      const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  Text(task.description,
                      style: const TextStyle(fontSize: 20, color: Colors.black87)),
                  const SizedBox(height: 30),
                  Chip(
                    label: Text(
                      task.status,
                      style: const TextStyle(color: Colors.white),
                    ),
                    backgroundColor: _statusColor(task.status),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'New':
        return Colors.green;
      case 'Completed':
        return Colors.blueAccent;
      case 'Cancelled':
        return Colors.redAccent;
      default:
        return Colors.grey;
    }
  }

  void _confirmDelete(Task task) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel',
                style: TextStyle(color: Colors.blueAccent)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () async {
              final success =
              await context.read<DeleteTaskViewmodel>().deleteTask(task.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(success ? Icons.check_circle : Icons.error_outline,
                          color: Colors.white),
                      const SizedBox(width: 12),
                      Text(
                        success
                            ? "Task deleted successfully!"
                            : "Failed to delete task",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                  backgroundColor: success ? Colors.green : Colors.redAccent,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  duration: const Duration(seconds: 3),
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
            child:
            const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showStatusDialog(Task task) {
    showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ['New', 'Completed', 'Cancelled'].map((status) {
            return Consumer<UpdateTaskViewModel>(
              builder: (context, updateTaskVM, child) => ListTile(
                leading: Icon(
                  status == 'New'
                      ? Icons.fiber_new
                      : status == 'Completed'
                      ? Icons.check_circle
                      : Icons.cancel,
                  color: _statusColor(status),
                ),
                title: Text(status),
                onTap: () async {
                  Navigator.pop(context);
                  final success =
                  await updateTaskVM.updateTask(task.id, status);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          Icon(
                              success
                                  ? Icons.check_circle
                                  : Icons.error_outline,
                              color: Colors.white),
                          const SizedBox(width: 12),
                          Text(
                            success
                                ? "Task Updated Successfully"
                                : "Failed to Update Task",
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      backgroundColor:
                      success ? Colors.green : Colors.redAccent,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      duration: const Duration(seconds: 3),
                    ),
                  );
                  if (success) {
                    final statusNow = _tabTitles[tabIndex];
                    await context
                        .read<TaskViewModel>()
                        .fetchTasksByStatus(statusNow);
                  }
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
