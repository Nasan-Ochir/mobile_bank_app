import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/user_model.dart';
import '../models/transaction_model.dart';
import '../models/bill_model.dart';

class FirebaseService {
  FirebaseAuth? _auth;
  FirebaseFirestore? _firestore;
  
  FirebaseAuth get auth {
    if (_auth == null) {
      try {
        _auth = FirebaseAuth.instance;
      } catch (e) {
        throw Exception('Firebase not initialized. Please set up Firebase configuration.');
      }
    }
    return _auth!;
  }
  
  FirebaseFirestore get firestore {
    if (_firestore == null) {
      try {
        _firestore = FirebaseFirestore.instance;
      } catch (e) {
        throw Exception('Firebase not initialized. Please set up Firebase configuration.');
      }
    }
    return _firestore!;
  }
  
  bool get isInitialized {
    try {
      Firebase.app();
      return true;
    } catch (e) {
      return false;
    }
  }

  // Auth Methods
  Future<UserCredential?> signUpWithEmail(String email, String password) async {
    if (!isInitialized) {
      throw Exception('Firebase not initialized. Please set up Firebase configuration.');
    }
    try {
      return await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  Future<UserCredential?> signInWithEmail(String email, String password) async {
    if (!isInitialized) {
      throw Exception('Firebase not initialized. Please set up Firebase configuration.');
    }
    try {
      return await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      throw Exception('Sign in failed: $e');
    }
  }

  Future<void> signOut() async {
    if (!isInitialized) return;
    await auth.signOut();
  }

  User? get currentUser {
    if (!isInitialized) return null;
    return auth.currentUser;
  }

  // User Methods
  Future<void> createUserProfile(UserModel user) async {
    if (!isInitialized) {
      throw Exception('Firebase not initialized. Please set up Firebase configuration.');
    }
    await firestore.collection('users').doc(user.id).set(user.toMap());
  }

  Future<UserModel?> getUserProfile(String userId) async {
    if (!isInitialized) {
      throw Exception('Firebase not initialized. Please set up Firebase configuration.');
    }
    final doc = await firestore.collection('users').doc(userId).get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data()!);
    }
    return null;
  }

  Future<void> updateWalletBalance(String userId, double newBalance) async {
    if (!isInitialized) {
      throw Exception('Firebase not initialized. Please set up Firebase configuration.');
    }
    await firestore.collection('users').doc(userId).update({
      'walletBalance': newBalance,
    });
  }

  // Transaction Methods
  Future<void> addTransaction(TransactionModel transaction) async {
    if (!isInitialized) {
      throw Exception('Firebase not initialized. Please set up Firebase configuration.');
    }
    await firestore.collection('transactions').doc(transaction.id).set(transaction.toMap());
  }

  Stream<List<TransactionModel>> getTransactions(String userId) {
    if (!isInitialized) {
      return Stream.value([]);
    }
    return firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TransactionModel.fromMap(doc.data()))
            .toList());
  }

  // Bill Methods
  Future<void> addBill(BillModel bill) async {
    if (!isInitialized) {
      throw Exception('Firebase not initialized. Please set up Firebase configuration.');
    }
    await firestore.collection('bills').doc(bill.id).set(bill.toMap());
  }

  Stream<List<BillModel>> getBills(String userId) {
    if (!isInitialized) {
      return Stream.value([]);
    }
    return firestore
        .collection('bills')
        .where('userId', isEqualTo: userId)
        .orderBy('dueDate', descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => BillModel.fromMap(doc.data()))
            .toList());
  }

  Future<void> updateBillStatus(String billId, BillStatus status, {String? receiptUrl}) async {
    if (!isInitialized) {
      throw Exception('Firebase not initialized. Please set up Firebase configuration.');
    }
    final updateData = {
      'status': status.toString().split('.').last,
      'paidDate': status == BillStatus.paid ? DateTime.now().toIso8601String() : null,
    };
    if (receiptUrl != null) {
      updateData['receiptUrl'] = receiptUrl;
    }
    await firestore.collection('bills').doc(billId).update(updateData);
  }
}

