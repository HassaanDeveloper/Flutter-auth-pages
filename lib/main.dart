import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Main application widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Signup Page',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), // Color scheme
        useMaterial3: true, // Use Material 3 design
      ),
      home: const SignupPage(title: 'Signup'), // Home page of the app
      debugShowCheckedModeBanner: false, // Disable debug banner
    );
  }
}

// Signup page widget
class SignupPage extends StatefulWidget {
  const SignupPage({super.key, required this.title});

  final String title; // Title for the signup page

  @override
  State<SignupPage> createState() => _SignupPageState();
}

// State for the SignupPage
class _SignupPageState extends State<SignupPage> {
  final _emailController = TextEditingController(); // Controller for email input
  final _usernameController = TextEditingController(); // Controller for username input
  final _passwordController = TextEditingController(); // Controller for password input
  final _confirmPasswordController = TextEditingController(); // Controller for confirm password input

  bool _isPasswordVisible = false; // For toggling password visibility
  bool _isConfirmPasswordVisible = false; // For toggling confirm password visibility

  // Function to toggle password visibility
  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible; // Change visibility state for password
    });
  }

  // Function to toggle confirm password visibility
  void _toggleConfirmPasswordVisibility() {
    setState(() {
      _isConfirmPasswordVisible = !_isConfirmPasswordVisible; // Change visibility state for confirm password
    });
  }

  // Function to handle signup button click
  void _signup() {
    String email = _emailController.text.trim(); // Get email input
    String username = _usernameController.text.trim(); // Get username input
    String password = _passwordController.text.trim(); // Get password input
    String confirmPassword = _confirmPasswordController.text.trim(); // Get confirm password input

    // Check if the password and confirm password match
    if (password != confirmPassword) {
      _showAlertDialog('Error', 'Passwords do not match!'); // Show error message if passwords don't match
      return;
    }

    // Simulate account creation and show success message
    _showAlertDialog('Success', 'Your account has been created successfully!');
  }

  // Function to show an alert dialog
  void _showAlertDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title), // Dialog title
          content: Text(message), // Dialog message
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 41, 41, 41), // App bar color
        title: Text(
          widget.title, // Title from the widget
          style: const TextStyle(
            color: Colors.orange, // Title color
            fontWeight: FontWeight.bold,
            fontFamily: 'Roboto',
            fontSize: 24, // Title font size
          ),
        ),
      ),
      backgroundColor: Colors.black, // Background color of the page
      body: Center(
        child: Container(
          width: 680,
          height: 750,
          padding: const EdgeInsets.all(20), // Padding for the container
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center the column
            children: [
              const Text(
                "Signup", // Signup title
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 40, // Font size of the title
                  color: Colors.white, // Title color
                ),
              ),
              const SizedBox(height: 30), // Spacing

              // Email TextField
              TextField(
                controller: _emailController, // Controller for email input
                keyboardType: TextInputType.emailAddress, // Email keyboard type
                style: const TextStyle(color: Colors.white), // Text color
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white12, // Background color of input field
                  labelText: 'Email', // Label text
                  labelStyle: const TextStyle(color: Colors.white70), // Label text color
                  hintText: 'Enter your email', // Hint text
                  hintStyle: const TextStyle(color: Colors.white54), // Hint text color
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10), // Rounded corners
                  ),
                  prefixIcon: const Icon(Icons.email, color: Colors.white), // Icon for email input
                ),
              ),
              const SizedBox(height: 16.0), // Spacing

              // Username TextField
              TextField(
                controller: _usernameController, // Controller for username input
                style: const TextStyle(color: Colors.white), // Text color
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white12, // Background color of input field
                  labelText: 'Username', // Label text
                  labelStyle: const TextStyle(color: Colors.white70), // Label text color
                  hintText: 'Enter your username', // Hint text
                  hintStyle: const TextStyle(color: Colors.white54), // Hint text color
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10), // Rounded corners
                  ),
                  prefixIcon: const Icon(Icons.person, color: Colors.white), // Icon for username input
                ),
              ),
              const SizedBox(height: 16.0), // Spacing

              // Password TextField with eye icon to toggle visibility
              TextField(
                controller: _passwordController, // Controller for password input
                obscureText: !_isPasswordVisible, // Toggle password visibility
                style: const TextStyle(color: Colors.white), // Text color
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white12, // Background color of input field
                  labelText: 'Password', // Label text
                  labelStyle: const TextStyle(color: Colors.white70), // Label text color
                  hintText: 'Enter your password', // Hint text
                  hintStyle: const TextStyle(color: Colors.white54), // Hint text color
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10), // Rounded corners
                  ),
                  prefixIcon: const Icon(Icons.lock, color: Colors.white), // Icon for password input
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off, // Eye icon to toggle visibility
                      color: Colors.white,
                    ),
                    onPressed: _togglePasswordVisibility, // Toggle visibility function
                  ),
                ),
              ),
              const SizedBox(height: 16.0), // Spacing

              // Confirm Password TextField with eye icon to toggle visibility
              TextField(
                controller: _confirmPasswordController, // Controller for confirm password input
                obscureText: !_isConfirmPasswordVisible, // Toggle confirm password visibility
                style: const TextStyle(color: Colors.white), // Text color
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white12, // Background color of input field
                  labelText: 'Confirm Password', // Label text
                  labelStyle: const TextStyle(color: Colors.white70), // Label text color
                  hintText: 'Confirm your password', // Hint text
                  hintStyle: const TextStyle(color: Colors.white54), // Hint text color
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10), // Rounded corners
                  ),
                  prefixIcon: const Icon(Icons.lock, color: Colors.white), // Icon for confirm password input
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off, // Eye icon to toggle visibility
                      color: Colors.white,
                    ),
                    onPressed: _toggleConfirmPasswordVisibility, // Toggle visibility function
                  ),
                ),
              ),
              const SizedBox(height: 30), // Spacing

              // Signup Button
              MouseRegion(
                cursor: SystemMouseCursors.click, // Change cursor on hover
                child: ElevatedButton(
                  onPressed: _signup, // Function to call on button press
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.resolveWith<Color>(
                      (Set<MaterialState> states) {
                        // Change button color based on hover and press states
                        if (states.contains(MaterialState.hovered)) {
                          return Colors.orange.withOpacity(0.8);
                        } else if (states.contains(MaterialState.pressed)) {
                          return Colors.orange.withOpacity(0.6);
                        }
                        return Colors.orange; // Default color
                      },
                    ),
                    padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 120), // Button padding
                    ),
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10), // Rounded button corners
                      ),
                    ),
                  ),
                  child: const Text(
                    'Signup', // Button text
                    style: TextStyle(
                      fontSize: 20, // Button text size
                      color: Colors.white, // Button text color
                      fontWeight: FontWeight.bold, // Button text weight
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20), // Spacing

              // Continue with Google Button
              TextButton.icon(
                onPressed: () {
                  // Implement Google sign-in functionality here
                  _showAlertDialog('Google Signup', 'This feature is coming soon!');
                },
                icon: const Icon(Icons.login, color: Colors.white), // Google icon
                label: const Text(
                  'Continue with Google',
                  style: TextStyle(color: Colors.white), // Text color for button
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
