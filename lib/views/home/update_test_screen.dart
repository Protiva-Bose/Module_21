// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../data/models/task/create_task_model.dart';
// import '../../view_models/task/update_test_viewmodel.dart';
// import 'home_screen.dart';
//
// class UpdateTaskScreen extends StatefulWidget {
//
//   const UpdateTaskScreen({Key? key}) : super(key: key);
//
//   @override
//   State<UpdateTaskScreen> createState() => _UpdateTaskScreenState();
// }
//
// class _UpdateTaskScreenState extends State<UpdateTaskScreen> {
//   final _formKey = GlobalKey<FormState>();
//   late TextEditingController _titleCtrl;
//   late TextEditingController _descCtrl;
//   late String _status;
//
//   @override
//   void initState() {
//     super.initState();
//     _titleCtrl = TextEditingController();
//     _descCtrl = TextEditingController();
//     _status = 'New';
//   }
//
//   @override
//   void dispose() {
//     _titleCtrl.dispose();
//     _descCtrl.dispose();
//     super.dispose();
//   }
//
//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     final String id = widget.task.id ?? '';
//     if (id.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Invalid task ID')),
//       );
//       return;
//     }
//
//     final updatedTask = Task(
//       id: id,
//       title: _titleCtrl.text.trim(),
//       description: _descCtrl.text.trim(),
//       status: _status,
//     );
//
//     final vm = context.read<UpdateTaskViewModel>();
//
//     final success = await vm.updateTask(id, updatedTask.status);
//
//     if (success) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Task updated successfully!')),
//         );
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const TaskListScreen()),
//         );
//       }
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(vm.error ?? 'Update failed')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Update Task')),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: _titleCtrl,
//                 decoration: const InputDecoration(labelText: 'Title'),
//                 validator: (v) => v!.isEmpty ? 'Required' : null,
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _descCtrl,
//                 decoration: const InputDecoration(labelText: 'Description'),
//                 validator: (v) => v!.isEmpty ? 'Required' : null,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 value: _status,
//                 items: const [
//                   DropdownMenuItem(value: 'New', child: Text('New')),
//                   DropdownMenuItem(value: 'Completed', child: Text('Completed')),
//                   DropdownMenuItem(value: 'Cancelled', child: Text('Cancelled')),
//                 ],
//                 onChanged: (v) => setState(() => _status = v!),
//                 decoration: const InputDecoration(labelText: 'Status'),
//               ),
//               const SizedBox(height: 24),
//               Consumer<UpdateTaskViewModel>(
//                 builder: (context, vm, child) {
//                   return vm.isLoading
//                       ? const CircularProgressIndicator()
//                       : ElevatedButton(
//                     onPressed: _submit,
//                     child: const Text('Update Task'),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
