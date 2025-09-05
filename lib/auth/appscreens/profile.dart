import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../screens/login.dart';

class StudentProfileDemoPage extends StatefulWidget {
  const StudentProfileDemoPage({super.key});

  @override
  State<StudentProfileDemoPage> createState() => _StudentProfileDemoPageState();
}

class _StudentProfileDemoPageState extends State<StudentProfileDemoPage> {
  final _formKey = GlobalKey<FormState>();

  String name = "";
  String email = "";
  String id = "";
  String stdid = "";

  // Controllers for editable fields
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController sectionController = TextEditingController();
  final TextEditingController yearController = TextEditingController();

  final FocusNode phoneFocus = FocusNode();
  final FocusNode sectionFocus = FocusNode();
  final FocusNode yearFocus = FocusNode();

  @override
  void dispose() {
    phoneController.dispose();
    sectionController.dispose();
    yearController.dispose();
    phoneFocus.dispose();
    sectionFocus.dispose();
    yearFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser!;
    final uid = user.uid;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("My Profile",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.blueGrey,
      ),
      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance.collection('students').doc(uid).get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("User data not found"));
          }

          var data = snapshot.data!.data() as Map<String, dynamic>;

          // Assign only once
          name = data['name'] ?? "";
          email = data['email'] ?? "";
          stdid = data['StdId'] ?? "";
          id = uid;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blueGrey,
                    child: Text(
                      name.isNotEmpty ? name[0] : "S",
                      style: const TextStyle(
                        fontSize: 40,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "ID: $stdid",
                    style: const TextStyle(
                      fontSize: 16,fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildInfoTile("Email", email, editable: false),
                  _buildInfoTile("Phone", phoneController.text,
                      editable: true,
                      controller: phoneController,
                      focusNode: phoneFocus,
                      nextFocus: yearFocus),
                  _buildInfoTile("Year", yearController.text,
                      editable: true,
                      controller: yearController,
                      focusNode: yearFocus,
                      nextFocus: sectionFocus),
                  _buildInfoTile("Section", sectionController.text,
                      editable: true,
                      controller: sectionController,
                      focusNode: sectionFocus,
                      nextFocus: null),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();

                        // Since only name, email, and id are in Firestore, you don't update Firestore here
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Profile updated locally!")),
                        );
                      }
                    },
                    icon: const Icon(Icons.save),
                    label: const Text("Save"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton.icon(
                    onPressed: () async {
                      try {
                        await FirebaseAuth.instance.signOut();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const Login()),
                              (route) => false,
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Logout failed: $e")),
                        );
                      }
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text("Logout"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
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

  Widget _buildInfoTile(String title, String value,
      {required bool editable,
        TextEditingController? controller,
        FocusNode? focusNode,
        FocusNode? nextFocus}) {
    return Card(
      color: Colors.white,
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: editable
            ? TextFormField(
          controller: controller,
          focusNode: focusNode,
          textInputAction: nextFocus != null ? TextInputAction.next : TextInputAction.done,
          decoration: const InputDecoration(border: InputBorder.none),
          validator: (val) {
            if (val == null || val.isEmpty) {
              return 'Field cannot be empty';
            }
            return null;
          },
          onFieldSubmitted: (_) {
            if (nextFocus != null) {
              FocusScope.of(context).requestFocus(nextFocus);
            }
          },
        )
            : Text(value),
        trailing: editable ? const Icon(Icons.edit, color: Colors.teal) : null,
      ),
    );
  }
}
