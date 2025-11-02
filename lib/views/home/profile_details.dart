import 'package:flutter/material.dart';
import 'package:module_t_oo/views/home/update_profile.dart';
import 'package:provider/provider.dart';
import '../../data/models/profile_details_model.dart';
import '../../view_models/profile_details_viewmodel.dart';

class ProfileDetails extends StatefulWidget {
  const ProfileDetails({super.key});

  @override
  State<ProfileDetails> createState() => _ProfileDetailsState();
}

class _ProfileDetailsState extends State<ProfileDetails> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileViewModel>().fetchProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          title: const Text('Profile',style: TextStyle(fontWeight: FontWeight.w600,fontSize: 30),)),
      body: Consumer<ProfileViewModel>(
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
                  Text(vm.errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => vm.fetchProfile(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final ProfileDetailsResponse? profile = vm.profile;
          if (profile == null || profile.data.isEmpty) {
            return const Center(child: Text('No profile data'));
          }

          final ProfileUser user = profile.data.first;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Image.asset('assets/icons/Group.png',scale: 3,),
                  GestureDetector(
                    onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => UpdateProfileScreen()),
                      );
                    },
                    child: Align(
                     alignment: Alignment.topRight,
                      child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.blueAccent.shade100,
                          ),
                          child: Icon(Icons.edit)),
                    ),
                  ),
                  Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                         // _buildRow('ID', user.id),
                          _buildRow('Email', user.email),
                          _buildRow('First Name', user.firstName),
                          _buildRow('Last Name', user.lastName),
                          _buildRow('Mobile', user.mobile),
                          _buildRow('Created', _formatDate(user.createdDate)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 18),
            ),
          ),
          Expanded(child: Text(value,style: TextStyle(fontWeight: FontWeight.w400,fontSize: 18),)),
        ],
      ),
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.year}-${_twoDigits(dt.month)}-${_twoDigits(dt.day)} '
        '${_twoDigits(dt.hour)}:${_twoDigits(dt.minute)}';
  }

  String _twoDigits(int n) => n.toString().padLeft(2, '0');
}