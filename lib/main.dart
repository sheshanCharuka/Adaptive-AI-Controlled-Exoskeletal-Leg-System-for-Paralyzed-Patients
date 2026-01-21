import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ExoPilot',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // --- SIMULATION VARIABLES ---
  // These simulate the data coming from the robot
  bool isSafe = true; 
  String currentStatus = "System Ready";
  String lastCommand = "STOP";

  // Function to simulate sending data to the robot
  void sendCommand(String command) {
    setState(() {
      lastCommand = command;
    });
    
    // Show a popup message to prove the button works
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sending Command: $command'),
        duration: const Duration(milliseconds: 600),
        backgroundColor: Colors.blue[800],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ExoSense Dashboard", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
        elevation: 4,
        actions: [
          // SIMULATION SWITCH (For Presentation Demo)
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: Row(
              children: [
                const Text("Simulate Obstacle:", style: TextStyle(color: Colors.white70, fontSize: 12)),
                Switch(
                  value: !isSafe, // Switch is ON when Safe is OFF
                  activeColor: Colors.redAccent,
                  activeTrackColor: Colors.white,
                  onChanged: (val) {
                    setState(() {
                      isSafe = !val; // Toggle safety
                      currentStatus = isSafe ? "System Ready" : "OBSTACLE DETECTED!";
                      if (!isSafe) lastCommand = "STOP (Safety Triggered)";
                    });
                  },
                ),
              ],
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            
            // --- 1. STATUS CARD (Green/Red) ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isSafe ? Colors.green[100] : Colors.red[100],
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
                border: Border.all(color: isSafe ? Colors.green : Colors.red, width: 2),
              ),
              child: Row(
                children: [
                  Icon(
                    isSafe ? Icons.check_circle : Icons.warning_amber_rounded,
                    color: isSafe ? Colors.green[700] : Colors.red[700],
                    size: 48,
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Safety Status", 
                          style: TextStyle(
                            color: isSafe ? Colors.green[900] : Colors.red[900],
                            fontWeight: FontWeight.bold,
                            fontSize: 14
                          )
                        ),
                        Text(
                          currentStatus,
                          style: TextStyle(
                            color: isSafe ? Colors.green[800] : Colors.red[900],
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // --- 2. CURRENT ACTION DISPLAY ---
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey[300]!)
                ),
                child: Text(
                  "Active Command: $lastCommand",
                  style: TextStyle(fontSize: 16, color: Colors.blue[800], fontStyle: FontStyle.italic, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            
            const SizedBox(height: 25),

            // --- 3. MOVEMENT CONTROLS ---
            const Text("Locomotion Controls", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ControlButton(
                    label: "WALK",
                    icon: Icons.directions_walk,
                    color: Colors.blueAccent,
                    onTap: () => sendCommand("WALK"),
                    isEnabled: isSafe, // Disable button if unsafe
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: ControlButton(
                    label: "SIT / STAND",
                    icon: Icons.chair_alt,
                    color: Colors.orangeAccent,
                    onTap: () => sendCommand("SIT"),
                    isEnabled: true, // Can always sit
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // --- 4. REHABILITATION MODE ---
            const Text("Therapy Mode", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Material(
              color: Colors.white,
              elevation: 4,
              borderRadius: BorderRadius.circular(15),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ExerciseSelectionScreen(
                        onCommandSent: (cmd) => sendCommand(cmd), // Pass the command back
                      ),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(15),
                child: Container(
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.purple.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.purple[50],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.accessibility_new, size: 30, color: Colors.purple),
                      ),
                      const SizedBox(width: 15),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Exercise Routine", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text("Start Leg Extension Therapy", style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const Spacer(),

            // --- 5. EMERGENCY STOP ---
            SizedBox(
              height: 60,
              child: ElevatedButton.icon(
                onPressed: () => sendCommand("STOP"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[800],
                  foregroundColor: Colors.white,
                  elevation: 5,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                icon: const Icon(Icons.stop_circle, size: 32),
                label: const Text("EMERGENCY STOP", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Button Widget
class ControlButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final bool isEnabled;

  const ControlButton({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ElevatedButton(
        onPressed: isEnabled ? onTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.grey[300],
          disabledForegroundColor: Colors.grey[500],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: isEnabled ? 4 : 0,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}


// --- NEW SCREEN: EXERCISE SELECTION ---

class ExerciseSelectionScreen extends StatelessWidget {
  final Function(String) onCommandSent;

  const ExerciseSelectionScreen({super.key, required this.onCommandSent});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Select Therapy", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.purple[800],
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Rehabilitation Protocols",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 5),
            Text(
              "Select a routine to begin assisted movement.",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 25),

            // --- EXERCISE 1: KNEE EXTENSION ---
            ExerciseCard(
              title: "Passive Knee Extension",
              description: "Robot lifts lower leg to 0°. Holds for 5s. Returns to 90°.",
              icon: Icons.accessibility,
              color: Colors.blue,
              command: "EXERCISE_KNEE",
              onTap: () {
                onCommandSent("EXERCISE_KNEE");
                _showSent(context, "Knee Extension");
              },
            ),

            // --- EXERCISE 2: SIT-TO-STAND ---
            ExerciseCard(
              title: "Sit-to-Stand Assist",
              description: "Coordinated hip and knee extension to help patient stand.",
              icon: Icons.chair_alt, // Represents sitting/standing
              color: Colors.orange,
              command: "EXERCISE_STAND",
              onTap: () {
                onCommandSent("EXERCISE_STAND");
                _showSent(context, "Sit-to-Stand");
              },
            ),

            // --- EXERCISE 3: MARCHING ---
            ExerciseCard(
              title: "Hip Flexion (Marching)",
              description: "Alternating leg lifts to maintain joint range of motion.",
              icon: Icons.directions_walk,
              color: Colors.green,
              command: "EXERCISE_MARCH",
              onTap: () {
                onCommandSent("EXERCISE_MARCH");
                _showSent(context, "Marching Drill");
              },
            ),

            // --- EXERCISE 4: SQUAT ASSIST ---
            ExerciseCard(
              title: "Squat Assistance",
              description: "Provides torque support for strength training.",
              icon: Icons.fitness_center,
              color: Colors.deepPurple,
              command: "EXERCISE_SQUAT",
              onTap: () {
                onCommandSent("EXERCISE_SQUAT");
                _showSent(context, "Squat Assist");
              },
            ),
          ],
        ),
      ),
    );
  }

  // Helper to show popup
  void _showSent(BuildContext context, String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Starting Routine: $name'),
        backgroundColor: Colors.purple[800],
        duration: const Duration(seconds: 1),
      ),
    );
  }
}

// --- HELPER WIDGET FOR THE CARDS ---
class ExerciseCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String command;
  final VoidCallback onTap;

  const ExerciseCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.command,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Icon Box
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 35),
                ),
                const SizedBox(width: 20),
                // Text Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18, 
                          fontWeight: FontWeight.bold,
                          color: Colors.black87
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 13, 
                          color: Colors.grey[600],
                          height: 1.2
                        ),
                      ),
                    ],
                  ),
                ),
                // Arrow
                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}