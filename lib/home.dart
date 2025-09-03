import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:untitled23firebase_g3/model/app_user.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late FirebaseAuth _auth;
  late FirebaseDatabase _firebaseDatabase;
  late User currentUser;
  late FirebaseFirestore _firestore;

  @override
  void initState() {
    _auth = FirebaseAuth.instance;
    _firebaseDatabase = FirebaseDatabase.instance;
    currentUser = _auth.currentUser!;
    _firestore = FirebaseFirestore.instance;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () => _logout(), icon: Icon(Icons.logout)),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => _saveUserData(),
              child: Text('Save User Data using ReadTime DB'),
            ),
            ElevatedButton(
              onPressed: () => _getSavedUserData(),
              child: Text('Get User Data using ReadTime DB'),
            ),
            Divider(),
            ElevatedButton(
              onPressed: () => _saveCurrentUser(),
              child: Text('Save User Data using FireStore DB'),
            ),
            ElevatedButton(
              onPressed: () => _getCurrentUser(),
              child: Text('Get User Data using FireStore DB'),
            ),
          ],
        ),
      ),
    );
  }

  void _logout() async {
    await _auth.signOut();
    Navigator.pop(context);
  }

  Future<void> _saveUserData() async {
    AppUser appUser = AppUser(
      id: currentUser.uid,
      email: currentUser.email!,
      displayName: 'Marwa',
      phone: '010659491215',
      address: 'Cairo, Egypt',
    );
    try {
      await _firebaseDatabase
          .ref()
          .child('users')
          .child(currentUser.uid)
          .set(appUser.toMap());
      print('Save User Data successful');
    } on FirebaseException catch (e) {
      print('Save User Data failed: ${e.message} ${[e.code]}');
    }
  }

  void _getSavedUserData() {
    try {
      _firebaseDatabase
          .ref()
          .child('users')
          .child(currentUser.uid)
          .onValue
          .listen((DatabaseEvent event) {
            print('Get User Data successful: ${event.snapshot.value}');
            Map<String, dynamic> userMap = Map.from(
              event.snapshot.value as Map<Object?, Object?>,
            );
            // print('User Name: $userMap');
            AppUser appUser = AppUser.fromMap(userMap);
            print('User Name: ${appUser.displayName}');
          });
    } on FirebaseException catch (e) {
      print('Get User Data failed: ${e.message} ${[e.code]}');
    }
  }

  Future<void> _saveCurrentUser() async {
    AppUser appUser = AppUser(
      id: currentUser.uid,
      email: currentUser.email!,
      displayName: 'Marwa',
      phone: '010659491215',
      address: 'Cairo, Egypt',
    );
    try {
      await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .set(appUser.toMap());
      print('Save User Data successful');
    } on FirebaseException catch (e) {
      print('Save User Data failed: ${e.message} ${[e.code]}');
    }
  }

  Future<void> _getCurrentUser() async {
    try {
      DocumentSnapshot snapshot = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .get();
      print('Get User Data successful: ${snapshot.data()}');
      AppUser user = AppUser.fromMap(snapshot.data() as Map<String, dynamic>);
      print('User Name: ${user.displayName}');
    } on FirebaseException catch (e) {
      print('Get User Data failed: ${e.message} ${[e.code]}');
    }
  }
}
