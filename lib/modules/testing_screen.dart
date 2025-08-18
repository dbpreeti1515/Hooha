import 'package:flutter/material.dart';
import 'package:hooha/utils/constants/app_colors.dart';

class TestingScreen extends StatefulWidget {
  @override
  _SubscriptionScreenState createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<TestingScreen> {
  // Initial selected index
  int selectedIndex = 1;

  // Define the gradient for the selected button
  final LinearGradient selectedGradient = LinearGradient(
    colors: [Color(0xFF48ABFF),
      Color(0xFFF44691)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // Define the gradient for the unselected buttons
  final LinearGradient unselectedGradient = LinearGradient(
    colors: [Colors.transparent, Colors.transparent,],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0B022C),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child:  Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color(0xff292143),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSubscriptionButton(
                title: '1 Month',
                index: 0,
              ),
              SizedBox(width: 15),
              _buildSubscriptionButton(
                title: '3 Months',
                index: 1,
              ),
              SizedBox(width: 15),
              _buildSubscriptionButton(
                title: '6 Months',
                index: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Function to build each button
  Widget _buildSubscriptionButton({required String title, required int index}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index; // Update the selected index
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: selectedIndex == index ? selectedGradient : unselectedGradient,
        ),
        child: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

