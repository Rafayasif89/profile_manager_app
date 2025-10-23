import 'package:flutter/material.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  String gender = "Male";
  bool isMarried = false;
  String selectedCity = "Lahore";

  final List<String> cities = ["Lahore", "Karachi", "Islamabad", "Multan"];

  bool isProfileSaved = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Profile Image ---
          Center(
            child: Column(
              children: const [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                      'https://cdn-icons-png.flaticon.com/512/3135/3135715.png'),
                ),
                SizedBox(height: 10),
                Text(
                  "Create Your Profile",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // --- TextFields ---
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: "Full Name",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const SizedBox(height: 15),

          TextField(
            controller: emailController,
            decoration: const InputDecoration(
              labelText: "Email Address",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.email),
            ),
          ),

          const SizedBox(height: 15),

          // --- Gender Radio Buttons ---
          const Text(
            "Gender:",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          Row(
            children: [
              Radio<String>(
                value: "Male",
                groupValue: gender,
                onChanged: (value) => setState(() => gender = value!),
              ),
              const Text("Male"),
              Radio<String>(
                value: "Female",
                groupValue: gender,
                onChanged: (value) => setState(() => gender = value!),
              ),
              const Text("Female"),
            ],
          ),

          // --- Checkbox ---
          CheckboxListTile(
            title: const Text("Married"),
            value: isMarried,
            onChanged: (value) => setState(() => isMarried = value ?? false),
          ),

          // --- Dropdown for city ---
          Row(
            children: [
              const Icon(Icons.location_city, color: Colors.indigo),
              const SizedBox(width: 10),
              DropdownButton<String>(
                value: selectedCity,
                items: cities
                    .map((city) =>
                    DropdownMenuItem(value: city, child: Text(city)))
                    .toList(),
                onChanged: (newValue) =>
                    setState(() => selectedCity = newValue!),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // --- Buttons ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    isProfileSaved = true;
                  });
                },
                icon: const Icon(Icons.save),
                label: const Text("Save"),
              ),
              OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    nameController.clear();
                    emailController.clear();
                    gender = "Male";
                    isMarried = false;
                    selectedCity = "Lahore";
                    isProfileSaved = false;
                  });
                },
                icon: const Icon(Icons.clear),
                label: const Text("Clear"),
              ),
            ],
          ),

          const SizedBox(height: 30),

          // --- Display Profile Info ---
          if (isProfileSaved)
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Profile Details:",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const Divider(),
                    Text("Name: ${nameController.text}"),
                    Text("Email: ${emailController.text}"),
                    Text("Gender: $gender"),
                    Text("Marital Status: ${isMarried ? 'Married' : 'Single'}"),
                    Text("City: $selectedCity"),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
