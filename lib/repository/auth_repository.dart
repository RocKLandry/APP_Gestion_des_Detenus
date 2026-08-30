import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Connexion avec email et mot de passe
  Future<User?> signInWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  // Inscription avec email et mot de passe
  Future<User?> createUserWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      throw Exception('Erreur d\'inscription: $e');
    }
  }

  // Connexion avec Google
  Future<User?> signInWithGoogle() async {
    try {
      // Déclenche le flux d'authentification Google
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      
      // L'utilisateur a annulé la connexion
      if (googleUser == null) return null; 

      // Obtient les détails d'authentification de la requête
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Crée un nouvel identifiant Firebase
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Connecte l'utilisateur dans Firebase avec cet identifiant
      UserCredential result = await _auth.signInWithCredential(credential);
      return result.user;
    } catch (e) {
      throw Exception('Erreur de connexion avec Google: $e');
    }
  }

  // Connexion avec Apple
  Future<User?> signInWithApple() async {
    // Implémentation à ajouter avec sign_in_with_apple package
    throw UnimplementedError('Connexion Apple non implémentée');
  }

  // Connexion avec numéro de téléphone
  Future<void> signInWithPhoneNumber(String phoneNumber) async {
    // Implémentation pour envoi du code SMS
    throw UnimplementedError('Connexion téléphone non implémentée');
  }

  // Vérifier le code SMS
  Future<User?> verifyPhoneNumber(String verificationId, String smsCode) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      UserCredential result = await _auth.signInWithCredential(credential);
      return result.user;
    } catch (e) {
      throw Exception('Erreur de vérification: $e');
    }
  }

  // Déconnexion
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Obtenir l'utilisateur actuel
  User? get currentUser => _auth.currentUser;

  // Stream pour écouter les changements d'état d'authentification
  Stream<User?> get authStateChanges => _auth.authStateChanges();
}