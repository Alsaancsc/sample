import 'package:flutter/material.dart';

class ProfileViewPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Row(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey[300],
              child: Icon(Icons.person, size: 50),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "USER NAME",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          Icon(Icons.verified, color: Colors.blue, size: 17),
                          SizedBox(width: 4),
                          Text("VERIFIED",
                              style: TextStyle(color: Colors.blue)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProfileEditPage()),
              );
            },
            child: Text("Update", style: TextStyle(color: Colors.blueAccent)),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          SizedBox(height: 20),
          _infoTile("Gender", "Male"),
          _infoTile("About", "I am good at Tasks I apply"),
          _infoTile("Skills", "Translation, Coding"),
          _infoTile("Tasks I can do", "Assignments, Lab-Record"),
          _infoTile("Transport", "Bike"),
          _infoTile("Languages", "Tamil, English"),
          _infoTile("Location", "Station Front Side"),
          _infoTile("Document Type", "Driving License"),
          SizedBox(height: 10),
          Container(
            height: 200,
            color: Colors.grey[300],
            child: Center(child: Text("Uploaded Document Image")),
          ),
        ],
      ),
    );
  }

  Widget _infoTile(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        Text(value),
        Divider(),
      ],
    );
  }
}

class ProfileEditPage extends StatefulWidget {
  const ProfileEditPage({Key? key}) : super(key: key);

  @override
  State<ProfileEditPage> createState() => _ProfileEditPageState();
}

class _ProfileEditPageState extends State<ProfileEditPage> {
  final TextEditingController aboutController =
      TextEditingController(text: "I am good at Tasks I apply");
  final TextEditingController locationController =
      TextEditingController(text: "Station Front Side");
  final TextEditingController transportController =
      TextEditingController(text: "Bike");
  final TextEditingController skillsController =
      TextEditingController(text: "Translation, Coding");
  final TextEditingController languageController =
      TextEditingController(text: "Tamil, English");
  final TextEditingController tasksController =
      TextEditingController(text: "Assignments, Lab-Record");

  String documentType = "Driving License";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Profile")),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey[300],
              child: Icon(Icons.person, size: 50),
            ),
          ),
          SizedBox(
            height: 160,
            child: TextField(
              controller: aboutController,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                labelText: "About",
                floatingLabelBehavior: FloatingLabelBehavior.auto,
              ),
            ),
          ),
          SizedBox(height: 10),
          _buildTextField("Location", locationController,
              helper:
                  "#choose your nearby Landmark (exact location not needed)",
              helperColor: Colors.orange),
          _buildTextField("Transport", transportController),
          _buildTextField("Skills", skillsController),
          _buildTextField("Language", languageController),
          _buildTextField("Choose Tasks You can Do", tasksController),
          SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: documentType,
            onChanged: (val) {
              setState(() => documentType = val!);
            },
            items: [
              "Driving License",
              "Passport",
            ]
                .map((doc) => DropdownMenuItem(value: doc, child: Text(doc)))
                .toList(),
            decoration: InputDecoration(
              labelText: "Document Id",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {String? helper, Color? helperColor}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            labelText: label,
            floatingLabelBehavior: FloatingLabelBehavior.auto,
          ),
        ),
        if (helper != null)
          Text(helper, style: TextStyle(color: helperColor ?? Colors.grey)),
        SizedBox(height: 10),
      ],
    );
  }
}
