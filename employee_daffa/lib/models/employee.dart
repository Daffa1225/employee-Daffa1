class Employee {
  final String id;
  final String nama;
  final String jabatan;

  Employee({required this.id, required this.nama, required this.jabatan});

  factory Employee.fromMap(String id, Map<String, dynamic> data) {
    return Employee(
      id: id,
      nama: data['nama'] ?? '',
      jabatan: data['jabatan'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'nama': nama, 'jabatan': jabatan};
  }
}
