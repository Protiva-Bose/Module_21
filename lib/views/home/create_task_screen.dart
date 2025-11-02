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
  final _titleCtrl = TextEditingController(text: 'Sofa');
  final _descCtrl = TextEditingController(text: 'Comfortable to sit');
  String _status = 'Completed';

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
      appBar: AppBar(title: const Text('Create Task')),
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
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descCtrl,
                  decoration: const InputDecoration(labelText: 'Description'),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _status,
                  items: const [
                    DropdownMenuItem(value: 'New', child: Text('New')),
                    DropdownMenuItem(value: 'Completed', child: Text('Completed')),
                    DropdownMenuItem(value: 'Cancelled', child: Text('Cancelled')),
                    DropdownMenuItem(value: 'Pending', child: Text('Pending')),
                  ],
                  onChanged: (v) => setState(() => _status = v!),
                  decoration: const InputDecoration(labelText: 'Status'),
                ),
                const SizedBox(height: 24),
        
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
                          const Icon(Icons.check_circle, color: Colors.green, size: 48),
                          Text('Task Created! ID: ${vm.createdTask!.id}'),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: vm.reset,
                            child: const Text('Create Another'),
                          ),
                        ],
                      );
                    }
        
                    return ElevatedButton(
                      onPressed: _submit,
                      child: const Text('Create Task'),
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