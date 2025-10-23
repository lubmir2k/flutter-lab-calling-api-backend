import 'package:flutter/material.dart';
import 'screens/get_posts_screen.dart';
import 'screens/post_create_screen.dart';
import 'screens/put_update_screen.dart';
import 'screens/delete_post_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter API Calling Lab',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ApiDemoHub(),
    );
  }
}

class ApiDemoHub extends StatelessWidget {
  const ApiDemoHub({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('API Calling Lab'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info card
            Card(
              color: Colors.deepPurple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.api, color: Colors.deepPurple.shade700),
                        const SizedBox(width: 8),
                        Text(
                          'About HTTP API Calls',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple.shade700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This comprehensive demo showcases all HTTP request methods (GET, POST, PUT, DELETE) '
                      'using the JSONPlaceholder API. Learn how to fetch, create, update, and delete data '
                      'from a REST API with real-world examples.',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // HTTP Methods Section
            _buildSectionTitle('HTTP Request Methods', Icons.http),
            const SizedBox(height: 8),
            _buildApiCard(
              context,
              'GET - Fetch Data',
              'Retrieve all posts from the API',
              Icons.download,
              Colors.blue,
              'Read data from server',
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const GetPostsScreen()),
              ),
            ),
            _buildApiCard(
              context,
              'POST - Create Data',
              'Create a new post on the server',
              Icons.add_circle,
              Colors.green,
              'Send new data to server',
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PostCreateScreen()),
              ),
            ),
            _buildApiCard(
              context,
              'PUT - Update Data',
              'Update an existing post',
              Icons.edit,
              Colors.orange,
              'Modify existing data',
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PutUpdateScreen()),
              ),
            ),
            _buildApiCard(
              context,
              'DELETE - Remove Data',
              'Delete a post from the server',
              Icons.delete_forever,
              Colors.red,
              'Remove data from server',
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DeletePostScreen()),
              ),
            ),
            const SizedBox(height: 24),

            // Info Note
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, color: Colors.blue.shade700),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Using JSONPlaceholder API',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'This demo uses JSONPlaceholder, a free fake REST API for testing and prototyping. '
                            'All requests are simulated and no actual data is persisted.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.blue.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildApiCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
    String methodDescription,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description),
            const SizedBox(height: 4),
            Text(
              methodDescription,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
