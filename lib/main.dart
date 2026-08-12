import 'package:flutter/material.dart';

void main() {
  runApp(const PersonalInfoApp());
}

class PersonalInfoApp extends StatelessWidget {
  const PersonalInfoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Info',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const PersonalInfoPage(),
    );
  }
}

class PersonalInfoPage extends StatelessWidget {
  const PersonalInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Info'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 600,
              ),
              child: Column(
                children: [
                  // Profile Card
                  Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          // Profile Photo
                          CircleAvatar(
                            radius: 70,
                            backgroundImage:
                                const AssetImage('assets/images/profile.png'),
                          ),

                          const SizedBox(height: 20),

                          // Name
                          const Text(
                            'Himanshu Kumar',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          // Course
                          const Text(
                            'B.Tech Computer Science & Engineering',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                            ),
                          ),

                          const SizedBox(height: 25),

                          // About Me
                          const Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'About Me',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'I am a Computer Science student interested in '
                            'app development and learning new technologies.',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Skills
                  Card(
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'My Skills',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: const [
                              Chip(
                                label: Text('Flutter'),
                                avatar: Icon(Icons.phone_android),
                              ),
                              Chip(
                                label: Text('Dart'),
                                avatar: Icon(Icons.code),
                              ),
                              Chip(
                                label: Text('Python'),
                                avatar: Icon(Icons.computer),
                              ),
                              Chip(
                                label: Text('Java'),
                                avatar: Icon(Icons.coffee),
                              ),
                              Chip(
                                label: Text('SQL'),
                                avatar: Icon(Icons.storage),
                              ),
                              Chip(
                                label: Text('GitHub'),
                                avatar: Icon(Icons.source),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Contact Information
                  Card(
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Contact Information',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          const ListTile(
                            leading: Icon(Icons.email),
                            title: Text('Email'),
                            subtitle: Text('himanshu@example.com'),
                          ),
                          const ListTile(
                            leading: Icon(Icons.phone),
                            title: Text('Phone'),
                            subtitle: Text('+91 XXXXX XXXXX'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),dir
          
        ),
      ),
    );
  }
}
