import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/task/create_task_model.dart';
import '../../view_models/task/create_task_viewmodel.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({Key? key}) : super(key: key);

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController(text: 'Type title');
  final _descCtrl = TextEditingController(text: 'Type Description...');
  String _status = 'New';

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final task = Task(
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      status: _status,
    );

    context.read<CreateTaskViewModel>().createTask(task);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 80,
        title: const Text(
          'Create Task',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _titleCtrl,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _descCtrl,
                  decoration: const InputDecoration(labelText: 'Description'),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 20),
                DropdownButtonFormField<String>(
                  value: _status,
                  items: const [
                    DropdownMenuItem(value: 'New', child: Text('New')),
                    DropdownMenuItem(
                      value: 'Completed',
                      child: Text('Completed'),
                    ),
                    DropdownMenuItem(
                      value: 'Cancelled',
                      child: Text('Cancelled'),
                    ),
                  ],
                  onChanged: (v) => setState(() => _status = v!),
                  decoration: const InputDecoration(labelText: 'Status'),
                ),
                const SizedBox(height: 70),

                // Watch the ViewModel state
                Consumer<CreateTaskViewModel>(
                  builder: (context, vm, child) {
                    if (vm.isLoading) {
                      return const CircularProgressIndicator();
                    }

                    if (vm.error != null) {
                      return Column(
                        children: [
                          Text(
                            vm.error!,
                            style: const TextStyle(color: Colors.red),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: vm.reset,
                            child: const Text('Retry'),
                          ),
                        ],
                      );
                    }

                    if (vm.createdTask != null) {
                      return Column(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 48,
                          ),
                          Text('Task Created! ID: ${vm.createdTask!.id}'),
                          const SizedBox(height: 8),
                          Text('Go Back Home',style: TextStyle(color: Colors.black,fontWeight: FontWeight.w600,fontSize: 16),),
                          const SizedBox(height: 30),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              minimumSize: const Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: vm.reset,
                            child: const Text('Create Another',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600,fontSize: 17),),
                          ),
                        ],
                      );
                    }

                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _submit,
                      child: Text('Create Task',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600,fontSize: 17),),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
