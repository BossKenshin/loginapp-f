import 'package:flutter/material.dart';
import 'package:loginapp/injection_container.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/list_users.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final listUsers = sl<ListUsers>();

    void _logout() {
      Navigator.pushReplacementNamed(context, '/');
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        actions: [
          IconButton(
            onPressed: () {
              _logout();
            },
            icon: Icon(Icons.login_rounded),
          ),
        ],
      ),
      body: FutureBuilder<List<User>>(
        future: listUsers(), // async call

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final accounts = snapshot.data ?? [];

          return Column(
            children: [
              Text(
                'List of User Accounts',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 10),
              Expanded(child: UserList(accounts)),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add your action here
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  ListView UserList(List<User> accounts) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: accounts.length,
      itemBuilder: (BuildContext context, int index) {
        final user = accounts[index];
        return Card(
          child: ListTile(
            title: Text(user.username),
            subtitle: Text(user.password),
          ),
        );
      },
    );
  }
}
