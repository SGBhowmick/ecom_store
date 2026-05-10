import 'package:flutter/material.dart';

class PersonalInfoPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Personal Info',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.grey),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 16),
            _buildProfilePicture(),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Edit profile picture',
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 16,
                  ),
                ),
                Icon(
                  Icons.edit,
                  color: Colors.blue,
                  size: 16,
                ),
              ],
            ),
            SizedBox(height: 24),
            _buildInfoRow('Gender', 'Male'),
            _buildInfoRow('Name', 'Aykan Arunov'),
            _buildInfoRow('Email', 'aikanarunov@gmail.com'),
            _buildInfoRow('Password', '********', isPassword: true),
            _buildInfoRow('Phone', '0888 686 258'),
            _buildInfoRow('My cards', 'Add or edit'),
            Spacer(),
          ],
        ),
      ),
      bottomSheet: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              fixedSize: Size.fromHeight(55),
              foregroundColor: Colors.white,
              backgroundColor: const Color.fromARGB(255, 158, 63, 11),
              padding: EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              minimumSize: Size(double.infinity, 50),
            ),
            child: Text(
              'Save',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfilePicture() {
    return Stack(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundImage: NetworkImage(
            'https://storage.googleapis.com/a1aa/image/NbowMFDSQpeAGQuFM8P1hj3fpL5arfwBMtaG6BpUhXs.jpg',
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 16,
            child: Icon(
              Icons.edit,
              color: Colors.grey,
              size: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String title, String value, {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          Divider(),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              Row(
                children: [
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  if (isPassword)
                    IconButton(
                      icon: Icon(Icons.edit, color: Colors.grey, size: 16),
                      onPressed: () {},
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
