import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const RescueBuddy());
}

class RescueBuddy extends StatelessWidget {
  const RescueBuddy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rescue Buddy',
      theme: ThemeData.dark(),
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return const HomePage();
          }

          return const LoginPage();
        },
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final password = TextEditingController();

  bool loading = false;

  Future login() async {
    try {
      setState(() => loading = true);

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Login Failed")),
      );
    }

    setState(() => loading = false);
  }

  Future signup() async {
    try {
      setState(() => loading = true);

      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Signup Failed")),
      );
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff141e30),
              Color(0xff243b55),
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Icon(
                  Icons.favorite,
                  color: Colors.red,
                  size: 100,
                ),

                const SizedBox(height: 20),

                const Text(
                  "Rescue Buddy",
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 40),

                TextField(
                  controller: email,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    hintText: "Email",
                    hintStyle: const TextStyle(color: Colors.black54),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: password,
                  obscureText: true,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    hintText: "Password",
                    hintStyle: const TextStyle(color: Colors.black54),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: loading ? null : login,
                    child: loading
                        ? const CircularProgressIndicator()
                        : const Text(
                            "LOGIN",
                            style: TextStyle(fontSize: 18),
                          ),
                  ),
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: signup,
                  child: const Text(
                    "Create New Account",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget serviceCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Container(
        height: 170,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            colors: [
              color.withOpacity(0.9),
              color.withOpacity(0.5),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.5),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: Colors.white.withOpacity(0.2),
              child: Icon(
                icon,
                color: Colors.white,
                size: 34,
              ),
            ),

            const SizedBox(height: 18),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("LifeLine AI"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff1e3c72),
              Color(0xff2a5298),
              Color(0xff6a11cb),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Rescue Buddy",
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Smart Emergency Healthcare Assistant",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xffff0844),
                          Color(0xffff5f6d),
                        ],
                      ),
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 42,
                          backgroundColor: Colors.white.withOpacity(0.25),
                          child: const Icon(
                            Icons.favorite,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),

                        const SizedBox(height: 22),

                        const Text(
                          "Emergency SOS",
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "Instant emergency help for accidents and medical crises",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 24),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.red,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 45,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(40),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SOSPage(),
                              ),
                            );
                          },
                          child: const Text(
                            "ACTIVATE",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  const Text(
                    "Services",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 25),

                  GridView.count(
  crossAxisCount: 2,
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  crossAxisSpacing: 20,
  mainAxisSpacing: 20,
  childAspectRatio: 0.9,
  children: [
    serviceCard(
      context,
      "Medical\nProfile",
      Icons.person_outline,
      Colors.deepPurple,
      const MedicalProfilePage(),
    ),

    serviceCard(
      context,
      "Emergency\nQR",
      Icons.qr_code,
      Colors.blue,
      const QRPage(),
    ),

    serviceCard(
      context,
      "AI\nAssistant",
      Icons.smart_toy,
      Colors.orange,
      const AIPage(),
    ),

    serviceCard(
      context,
      "Nearby\nHospitals",
      Icons.local_hospital,
      Colors.green,
      const HospitalPage(),
    ),

    serviceCard(
      context,
      "Emergency\nGuides",
      Icons.health_and_safety,
      Colors.red,
      const EmergencyGuidePage(),
    ),
  ],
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

class BeautifulPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final Widget child;

  const BeautifulPage({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color.withOpacity(0.8),
              Colors.black,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Icon(icon, color: Colors.white, size: 30),

                    const SizedBox(width: 12),

                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Expanded(child: child),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MedicalProfilePage extends StatefulWidget {
  const MedicalProfilePage({super.key});

  @override
  State<MedicalProfilePage> createState() => _MedicalProfilePageState();
}

class _MedicalProfilePageState extends State<MedicalProfilePage> {
  final nameController = TextEditingController();
  final bloodController = TextEditingController();
  final allergyController = TextEditingController();
  final contactController = TextEditingController();
  final conditionController = TextEditingController();

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future loadData() async {
    final user = FirebaseAuth.instance.currentUser;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .get();

    if (doc.exists) {
      final data = doc.data();

      nameController.text = data?['name'] ?? '';
      bloodController.text = data?['blood'] ?? '';
      allergyController.text = data?['allergy'] ?? '';
      contactController.text = data?['contact'] ?? '';
      conditionController.text = data?['condition'] ?? '';
    }

    setState(() {
      loading = false;
    });
  }

  Future saveData() async {
    final user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user!.uid)
        .set({
      'name': nameController.text,
      'blood': bloodController.text,
      'allergy': allergyController.text,
      'contact': contactController.text,
      'condition': conditionController.text,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Medical Profile Saved"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return BeautifulPage(
      title: "Medical Profile",
      icon: Icons.person,
      color: Colors.deepPurple,
      child: ListView(
        children: [
          customField(nameController, "Name"),
          customField(bloodController, "Blood Group"),
          customField(allergyController, "Allergies"),
          customField(contactController, "Emergency Contact"),
          customField(conditionController, "Medical Condition"),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: saveData,
            child: const Text("SAVE PROFILE"),
          ),
        ],
      ),
    );
  }
}

class QRPage extends StatelessWidget {
  const QRPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BeautifulPage(
      title: "Emergency QR",
      icon: Icons.qr_code,
      color: Colors.blue,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: QrImageView(
            data: "LifeLine AI Emergency QR",
            version: QrVersions.auto,
            size: 250,
          ),
        ),
      ),
    );
  }
}

class AIPage extends StatelessWidget {
  const AIPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BeautifulPage(
      title: "AI Assistant",
      icon: Icons.smart_toy,
      color: Colors.orange,
      child: ListView(
        children: [
          aiBox("🩺 Check symptoms"),
          aiBox("💊 Medicine reminder"),
          aiBox("🚑 Emergency guidance"),
          aiBox("❤️ Heart rate tips"),
        ],
      ),
    );
  }
}

class HospitalPage extends StatelessWidget {
  const HospitalPage({super.key});

  Widget hospital(String name, String distance) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 28,
            backgroundColor: Colors.green,
            child: Icon(Icons.local_hospital, color: Colors.white),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  distance,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BeautifulPage(
      title: "Nearby Hospitals",
      icon: Icons.local_hospital,
      color: Colors.green,
      child: ListView(
        children: [
          hospital("City Hospital", "1.2 km"),
          hospital("Apollo Hospital", "2.5 km"),
          hospital("Emergency Care", "3.1 km"),
        ],
      ),
    );
  }
}

class SOSPage extends StatefulWidget {
  const SOSPage({super.key});

  @override
  State<SOSPage> createState() => _SOSPageState();
}

class _SOSPageState extends State<SOSPage> {
  bool sending = false;

  Future sendSOS() async {
    setState(() {
      sending = true;
    });

    final user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance.collection('sos_alerts').add({
      'email': user?.email,
      'time': DateTime.now(),
      'status': 'ACTIVE',
    });

    setState(() {
      sending = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Emergency SOS Sent"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BeautifulPage(
      title: "Emergency SOS",
      icon: Icons.warning,
      color: Colors.red,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.red.withOpacity(0.2),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: Colors.red,
                size: 100,
              ),

              const SizedBox(height: 20),

              const Text(
                "Emergency SOS",
                style: TextStyle(
                  fontSize: 34,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Send emergency alert instantly",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: sending ? null : sendSOS,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 18,
                  ),
                ),
                child: sending
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text(
                        "SEND SOS",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget customField(
  TextEditingController controller,
  String hint,
) {
  return Container(
    margin: const EdgeInsets.only(bottom: 18),
    child: TextField(
      controller: controller,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.w500,
      ),
      cursorColor: Colors.black,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Colors.black54,
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    ),
  );
}

Widget aiBox(String text) {
  return Container(
    margin: const EdgeInsets.only(bottom: 18),
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.1),
      borderRadius: BorderRadius.circular(22),
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
class EmergencyGuidePage extends StatelessWidget {
  const EmergencyGuidePage({super.key});

  Widget guideCard(
    String title,
    String emoji,
    Color color,
    List<String> steps,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withOpacity(0.35),
            color.withOpacity(0.15),
          ],
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$emoji  $title",
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 20),

          ...steps.map(
            (step) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                "• $step",
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BeautifulPage(
      title: "Emergency Guides",
      icon: Icons.health_and_safety,
      color: Colors.red,
      child: ListView(
        children: [
          guideCard(
            "Heart Attack",
            "❤️",
            Colors.red,
            [
              "Call emergency services immediately",
              "Make the person sit calmly",
              "Loosen tight clothes",
              "Give aspirin if available",
              "Monitor breathing carefully",
            ],
          ),

          guideCard(
            "CPR Guide",
            "🫀",
            Colors.pink,
            [
              "Check responsiveness",
              "Call ambulance immediately",
              "Place hands on chest center",
              "Push hard and fast",
              "100–120 compressions per minute",
            ],
          ),

          guideCard(
            "Choking",
            "😮",
            Colors.orange,
            [
              "Ask if person is choking",
              "Encourage strong coughing",
              "Give 5 back blows",
              "Perform Heimlich maneuver",
              "Call emergency help if unconscious",
            ],
          ),

          guideCard(
            "Severe Bleeding",
            "🩸",
            Colors.deepPurple,
            [
              "Apply direct pressure immediately",
              "Use clean cloth or bandage",
              "Raise injured area if possible",
              "Do not remove soaked cloth",
              "Seek emergency medical help",
            ],
          ),
        ],
      ),
    );
  }
}
class CPRGuidePage extends StatelessWidget {
  const CPRGuidePage({super.key});

  Widget step(String image, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              image,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BeautifulPage(
      title: "CPR Guide",
      icon: Icons.favorite,
      color: Colors.red,
      child: ListView(
        children: [

          step(
            'assets/images/cpr1.jpeg',
            '1. Check if the person responds',
          ),
        ],
      ),
    );
  }
}