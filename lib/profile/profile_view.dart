import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/config_server.dart';
import 'package:flutter_application_1/profile/profile_service.dart';
import 'package:flutter_application_1/splash/native_service/secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Future<UserProfile>? futureUserProfile;
  final SecureStorage secureStorage = SecureStorage();
  String? userToken;
  late UserProfile userProfile;
  File? image;
  final _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadTokenAndFetchProfile();
  }

  Future<void> _loadProfileImage(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final imagePath = prefs.getString('profile_image_path_$email');
    if (imagePath != null && imagePath.isNotEmpty) {
      setState(() {
        image = File(imagePath);
      });
    } else {
      setState(() {
        image = null;
      });
    }
  }

  Future<void> _saveProfileImagePath(String email, String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_image_path_$email', path);
  }

  Future<void> _removeProfileImagePath(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('profile_image_path_$email');
  }

  Future<void> getImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final imageFile = File(pickedFile.path);
      try {
        await UploadImage(imageFile);
        await _saveProfileImagePath(userProfile.email, pickedFile.path);
        setState(() {
          image = imageFile;
        });
      } catch (e) {
        print('Failed to upload image: $e');
      }
    } else {
      print('No image selected');
    }
  }

  Future<void> deleteImage() async {
    setState(() {
      image = null;
    });
    await _removeProfileImagePath(userProfile.email);
    await UploadImage(File('assets/images/profile1.png'));
  }

  Future<void> UploadImage(File image) async {
    var headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $userToken',
    };
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/image'),
    );
    request.files.add(await http.MultipartFile.fromPath('image', image.path));
    request.headers.addAll(headers);

    try {
      http.StreamedResponse response = await request.send();
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Profile picture updated successfully')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update profile picture')),
        );
      }
    } catch (e) {
      print('Error uploading image: $e');
      throw Exception('Failed to upload image');
    }
  }

  Future<void> _loadTokenAndFetchProfile() async {
    userToken = await secureStorage.read('token');
    if (userToken != null) {
      futureUserProfile = fetchUserProfile(userToken!);
      futureUserProfile!.then((profile) {
        setState(() {
          userProfile = profile;
          _loadProfileImage(userProfile.email);
        });
      });
    }
  }

  Future<void> _changePassword(String currentPassword, String newPassword, String confirmPassword) async {
    final response = await http.post(
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/change'),
      headers: {
        'Authorization': 'Bearer $userToken',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'current_password': currentPassword,
        'password': newPassword,
        'password_confirmation': confirmPassword,
      }),
    );
    if (response.statusCode == 200) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Password changed successfully')));
    } else {
      final errorResponse = jsonDecode(response.body);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Please enter your current password correctly')));
    }
  }

  Future<void> _deleteProfile() async {
    final response = await http.post(
      Uri.parse('${ServerConfiguration.domainNameServer}/api/user/softDelete'),
      headers: {
        'Authorization': 'Bearer $userToken',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Profile deleted successfully')));
      Navigator.of(context).pushReplacementNamed('/logIn');
    } else if (response.statusCode == 400) {
      final jsonResponse = json.decode(response.body);
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(jsonResponse['message'])));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete profile')));
    }
  }

  void _showChangePasswordDialog() {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    String? currentPasswordError;
    String? newPasswordError;
    String? confirmPasswordError;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            void _validateAndSave() {
              setState(() {
                currentPasswordError = currentPasswordController.text.isEmpty
                    ? 'Current password is required'
                    : null;
                if (newPasswordController.text.isEmpty) {
                  newPasswordError = 'New password is required';
                } else if (newPasswordController.text == currentPasswordController.text) {
                  newPasswordError = 'New password cannot be the same as the current password';
                } else {
                  newPasswordError = null;
                }
                confirmPasswordError = confirmPasswordController.text != newPasswordController.text
                    ? 'Passwords do not match'
                    : null;
              });

              if (currentPasswordError == null &&
                  newPasswordError == null &&
                  confirmPasswordError == null) {
                _changePassword(
                  currentPasswordController.text,
                  newPasswordController.text,
                  confirmPasswordController.text,
                );
              }
            }

            return AlertDialog(
              title: Text('Change Password'),
              content: SingleChildScrollView( // استخدام SingleChildScrollView لتمكين التمرير في حال زادت المحتويات عن المساحة المتاحة
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: currentPasswordController,
                      decoration: InputDecoration(
                        labelText: 'Current Password',
                        errorText: currentPasswordError,
                      ),
                      obscureText: true,
                    ),
                    TextField(
                      controller: newPasswordController,
                      decoration: InputDecoration(
                        labelText: 'New Password',
                        errorText: newPasswordError,
                      ),
                      obscureText: true,
                    ),
                    TextField(
                      controller: confirmPasswordController,
                      decoration: InputDecoration(
                        labelText: 'Confirm New Password',
                        errorText: confirmPasswordError,
                      ),
                      obscureText: true,
                      onChanged: (value) {
                        // تحقق من صحة الحقل أثناء الكتابة إذا لزم الأمر
                        setState(() {
                          if (value != newPasswordController.text) {
                            confirmPasswordError = 'Passwords do not match';
                          } else {
                            confirmPasswordError = null;
                          }
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: _validateAndSave,
                  child: Text('Save'),
                ),
              ],
            );

          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: futureUserProfile == null
          ? Center(child: CircularProgressIndicator())
          : FutureBuilder<UserProfile>(
        future: futureUserProfile,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            userProfile = snapshot.data!;
            return SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20),
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: image != null
                        ? FileImage(image!)
                        : AssetImage('assets/images/profile1.png')
                    as ImageProvider,
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.transparent,
                  ),
                  SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      getImage();},
                    child: Text(
                      'Change Profile Picture',
                      style: TextStyle(
                        fontFamily: 'Pandaify',
                        fontSize: 15,
                        color: Color.fromARGB(255, 75, 41, 159),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () { deleteImage();},
                    child: Text(
                      'Delete Your Picture',
                      style: TextStyle(
                          fontFamily: 'Pandaify',
                          fontSize: 11,
                          color: Colors.redAccent),
                    ),
                  ),
                  SizedBox(height: 12),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 11),
                    child: Divider(
                      thickness: 1,
                      color: Color.fromARGB(255, 190, 189, 189),
                    ),
                  ),
                  SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Profile Information',
                      style: TextStyle(
                        fontFamily: 'Roboto-Medium',
                        fontSize: 20,
                        color: Colors.blue
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Name',
                        style: TextStyle(
                          color: Colors.grey,
                          fontFamily: 'Roboto-Medium',
                        ),
                      ),
                      Text(
                        userProfile!.name,
                        style: TextStyle(
                            fontFamily: 'Rubik',
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                      InkWell(
                        onTap: () =>
                            _showEditDialog('Name', userProfile.name),
                        child: Icon(Icons.edit, size: 20),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Gender',
                        style: TextStyle(
                          color: Colors.grey,
                          fontFamily: 'Roboto-Medium',
                        ),
                      ),
                      Text(
                        userProfile!.gender,
                        style: TextStyle(
                            fontFamily: 'Rubik',
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                      InkWell(
                        onTap: () =>
                            _showEditDialog('Gender', userProfile.gender),
                        child: Icon(Icons.edit, size: 20),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 11),
                    child: Divider(
                      thickness: 1,
                      color: Color.fromARGB(255, 190, 189, 189),
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Personal Information',
                      style: TextStyle(
                          fontFamily: 'Roboto-Medium', fontSize: 20,color: Colors.blue),
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Age',
                        style: TextStyle(
                          color: Colors.grey,
                          fontFamily: 'Roboto-Medium',
                        ),
                      ),
                      Text(
                        userProfile!.age.toString(),
                        style: TextStyle(
                            fontFamily: 'Rubik',
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                      InkWell(
                        onTap: () => _showEditDialog(
                            'Age', userProfile.age.toString()),
                        child: Icon(Icons.edit, size: 20),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Row(
                    children: [
                      Text(
                        'E_mail',
                        style: TextStyle(
                          fontFamily: 'Roboto-Medium',
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(
                        width: 60,
                      ),
                      Text(
                        userProfile!.email,
                        style: TextStyle(
                            fontFamily: 'Rubik',
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      Text(
                        'Phone Number ',
                        style: TextStyle(
                          fontFamily: 'Roboto-Medium',
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(
                        width: 30,
                      ),
                      Text(
                        userProfile!.phone_number,
                        style: TextStyle(
                            fontFamily: 'Rubik',
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Row(
                    children: [
                      Text(
                        'Country ',
                        style: TextStyle(
                          fontFamily: 'Roboto-Medium',
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(
                        width: 105,
                      ),
                      Text(
                        userProfile!.nationality,
                        style: TextStyle(
                            fontFamily: 'Rubik',
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Row(
                    children: [
                      Text(
                        'Balance ',
                        style: TextStyle(
                          fontFamily: 'Roboto-Medium',
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(
                        width: 105,
                      ),
                      Text(
                        userProfile!.balance.toString(),
                        style: TextStyle(
                            fontFamily: 'Rubik',
                            fontSize: 13,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Update Your Password ',
                        style: TextStyle(
                            fontFamily: 'Roboto-Medium',
                            color: Color.fromARGB(255, 44, 58, 93)),
                      ),
                      InkWell(
                        onTap: _showChangePasswordDialog,
                        child: Icon(Icons.arrow_forward_ios),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: _deleteProfile,
                    child: Text('Delete Profile'),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
  void _showEditDialog(String field, String currentValue) {
    TextEditingController controller =
    TextEditingController(text: currentValue);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Edit $field',
            style: TextStyle(fontFamily: 'Roboto-Medium'),
          ),
          content: field == 'Gender'
              ? DropdownButtonFormField<String>(
            value: currentValue,
            items: ['male', 'female']
                .map((String value) => DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            ))
                .toList(),
            onChanged: (newValue) {
              controller.text = newValue!;
            },
            decoration: InputDecoration(hintText: 'Select new $field'),
          )
              : TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter new $field',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                bool validInput = true;
                String errorMessage = '';

                if (controller.text.isEmpty) {
                  validInput = false;
                  errorMessage = '$field cannot be empty';
                } else if (field == 'Name') {
                  if (controller.text.length > 10) {
                    validInput = false;
                    errorMessage = 'Name is too long';
                  } else if (RegExp(r'\d').hasMatch(controller.text)) {
                    validInput = false;
                    errorMessage = 'Name cannot contain numbers';
                  }
                } else if (field == 'Age') {
                  int age = int.parse(controller.text);
                  if (age < 18 || age > 90) {
                    validInput = false;
                    errorMessage = 'Age must be between 18 and 90';
                  }
                }

                if (validInput) {
                  setState(() {
                    if (field == 'Name') {
                      userProfile.name = controller.text;
                    } else if (field == 'Gender') {
                      userProfile.gender = controller.text;
                    } else if (field == 'Age') {
                      userProfile.age = int.parse(controller.text);
                    }
                  });
                  if (userToken != null) {
                    updateUserProfile(userToken!, userProfile);
                  }
                  Navigator.of(context).pop();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(errorMessage)),
                  );
                }
              },
              child: Text(
                'Save',
                style: TextStyle(fontFamily: 'Roboto-Medium'),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Cancel',
                style: TextStyle(
                    fontFamily: 'Roboto-Medium', color: Colors.redAccent),
              ),
            ),
          ],
        );
      },
    );
  }
}

