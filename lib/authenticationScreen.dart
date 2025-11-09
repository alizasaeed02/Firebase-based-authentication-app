import 'package:firebase_auth/firebase_auth.dart';

class AuthService{
  final FirebaseAuth _auth=FirebaseAuth.instance;
  Future<void> signUp(String userEmail,String Password) async{
    try{
      UserCredential userCredential=
      await _auth.createUserWithEmailAndPassword(email: userEmail,
          password: Password);
    }
    catch(e)
    {
      print('Error in signup:$e');
    }}
  Future<void> login(String userEmail,String Password) async{
    try{
      UserCredential userCredential=
      await _auth.signInWithEmailAndPassword(email: userEmail,
          password: Password);
    }
    catch(e)
    {
      print('Error in login:$e');
    }}
  Future<void> SignOut() async{
    await _auth.signOut();
  }
  User? getCurrentUser(){
    return _auth.currentUser;
  }

}