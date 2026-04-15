import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/employee.dart';
import 'add_karyawan_screen.dart';

class KaryawanListScreen extends StatefulWidget {
  const KaryawanListScreen({super.key});

  @override
  State<KaryawanListScreen> createState() => _KaryawanListScreenState();
}

class _KaryawanListScreenState extends State<KaryawanListScreen> {
  final _database = FirebaseDatabase.instance.ref().child('karyawan');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Karyawan'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: StreamBuilder<DatabaseEvent>(
        stream: _database.onValue,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: \${snapshot.error}'));
          }

          final data = snapshot.data?.snapshot.value as Map<dynamic, dynamic>?;
          if (data == null || data.isEmpty) {
            return const Center(child: Text('Belum ada data karyawan'));
          }

          final employees = <Employee>[];
          data.forEach((key, value) {
            final mapValue = Map<String, dynamic>.from(value as Map);
            employees.add(Employee.fromMap(key as String, mapValue));
          });

          return ListView.builder(
            itemCount: employees.length,
            itemBuilder: (context, index) {
              final employee = employees[index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(employee.nama),
                  subtitle: Text(employee.jabatan),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => const AddKaryawanScreen(),
          ));
        },
        tooltip: 'Tambah Karyawan',
        child: const Icon(Icons.add),
      ),
    );
  }
}
