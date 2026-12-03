import 'package:flutter/material.dart';
import 'employee.dart';
import 'employee_api.dart';

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() => _EmployeeListScreenState();
}

class _EmployeeListScreenState extends State<EmployeeListScreen> {
  final _api = EmployeeApi();
  late Future<List<Employee>> _future = _api.fetchEmployees();

  Future<void> _reload() async {
    final next = _api.fetchEmployees();
    setState(() => _future = next);
    try {
      await next;
    } catch (_) {/* error is rendered by the FutureBuilder */}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Employees')),
      body: FutureBuilder<List<Employee>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.error_outline, size: 40),
                  const SizedBox(height: 8),
                  Text('Could not load employees\n${snap.error}', textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  FilledButton(onPressed: _reload, child: const Text('Retry')),
                ]),
              ),
            );
          }
          final list = snap.data!;
          if (list.isEmpty) return const Center(child: Text('No employees found'));
          return RefreshIndicator(
            onRefresh: _reload,
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: list.length,
              itemBuilder: (_, i) => _EmployeeCard(e: list[i]),
            ),
          );
        },
      ),
    );
  }
}

class _EmployeeCard extends StatelessWidget {
  final Employee e;
  const _EmployeeCard({required this.e});

  @override
  Widget build(BuildContext context) {
    final green = e.isHighlighted;
    return Card(
      color: green ? Colors.green.shade100 : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: green ? Colors.green : Colors.grey.shade300, width: green ? 1.5 : 1),
      ),
      child: ListTile(
        title: Text(e.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('${e.designation} · ${e.department}\n'
            'Joined ${e.joiningDate} · ${e.yearsOfService} yrs'),
        isThreeLine: true,
        trailing: Chip(
          label: Text(e.isActive ? 'Active' : 'Inactive'),
          backgroundColor: e.isActive ? Colors.green.shade50 : Colors.grey.shade200,
        ),
      ),
    );
  }
}
