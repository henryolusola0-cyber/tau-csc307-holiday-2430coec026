import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Digital ID',

      theme: ThemeData(
        brightness: isDarkMode ? Brightness.dark : Brightness.light,
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Student Digital ID'),
          centerTitle: true,
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const SizedBox(height: 20),

              const CircleAvatar(
                radius: 65,
                backgroundColor: Colors.blue,
                child: Icon(Icons.person, size: 75, color: Colors.white),
              ),

              const SizedBox(height: 20),

              const Text(
                'John Emmanuel Henry',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              const Text(
                'Software Engineering Student',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 25),

              Card(
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.badge),
                      title: Text('Matric Number'),
                      subtitle: Text('24/30COEC026'),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.school),
                      title: Text('Department'),
                      subtitle: Text('Software Engineering'),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.layers),
                      title: Text('Level'),
                      subtitle: Text('300 Level'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'About Me',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                'I am John Emmanuel Henry, a 300-level '
                'Software Engineering student passionate '
                'about technology, programming and mobile '
                'application development.',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              const Text(
                'Contact Information',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.email),
                      title: Text('Email'),
                      subtitle: Text('Add your email address'),
                    ),
                    ListTile(
                      leading: Icon(Icons.phone),
                      title: Text('Phone'),
                      subtitle: Text('Add your phone number'),
                    ),
                    ListTile(
                      leading: Icon(Icons.code),
                      title: Text('GitHub'),
                      subtitle: Text('Add your GitHub username'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Card(
                child: SwitchListTile(
                  title: const Text('Dark Mode'),
                  secondary: const Icon(Icons.dark_mode),
                  value: isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      isDarkMode = value;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
