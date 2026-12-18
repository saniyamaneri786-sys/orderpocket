import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'orders_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 1. Form Key: Tracks and validates all input fields together
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // 2. Controllers: Read the text typed by the user
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // 3. State Variable: Controls whether the password is hidden (••••)
  bool _obscurePassword = true;

  // 4. Temporary mock users (We will replace this with Hive & MySQL later)
  final Map<String, Map<String, String>> _mockUsers = {
    'owner': {'password': '123456', 'role': 'Owner', 'name': 'Shop Owner'},
    'staff': {'password': '123456', 'role': 'Staff', 'name': 'Billing Staff'},
  };

  void _handleLogin() {
    // Step A: Run all validator functions on the form
    if (!_formKey.currentState!.validate()) {
      return; // Stop here if any box is empty or invalid
    }

    String username = _usernameController.text.trim().toLowerCase();
    String password = _passwordController.text.trim();

    // Step B: AUTHENTICATION (Verify username and password)
    if (_mockUsers.containsKey(username) &&
        _mockUsers[username]!['password'] == password) {
      String role = _mockUsers[username]!['role']!;
      String displayName = _mockUsers[username]!['name']!;

      // Step C: AUTHORIZATION (Route based on role)
      if (role == 'Owner') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => DashboardScreen(userName: displayName),
          ),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => OrdersScreen(userName: displayName, role: role),
          ),
        );
      }
    } else {
      // Login failed: Show an error message at the bottom
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid login. Try owner/123456 or staff/123456'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    // Free up memory when this screen is destroyed
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // SingleChildScrollView prevents yellow/black overflow errors when the phone keyboard pops up
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.storefront, size: 75, color: Colors.purple),
                  const SizedBox(height: 12),
                  const Text(
                    'OrderPocket',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Business Management System',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 32),

                  // Username Field
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your username';
                      }
                      return null; // Returning null means "no error"
                    },
                  ),
                  const SizedBox(height:16),

                  // Password Field
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock),
                      border: const OutlineInputBorder(),
                      // Eye icon to toggle password visibility
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  // Login Button
                  ElevatedButton(
                    onPressed: _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('LOGIN', style: TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}