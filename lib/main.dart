import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true, 
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Login Screen",
          style: TextStyle(color: Colors.white), 
        ),
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white), 
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              
              const FlutterLogo(size: 60),

              const SizedBox(height: 40),

              // Input Email
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),

              // Input Password
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
                child: TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Tombol Login
              SizedBox(
                width: 200,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    backgroundColor: Colors.blue,
                  ),
                  onPressed: () {},
                  child: const Text("Log In"),
                ),
              ),

              const SizedBox(height: 10),

              // Link Lupa Password
              TextButton(
                onPressed: () {},
                child: const Text("Forgot password?"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
