// Validation Test for Owner Search from Users Collection
// This file tests the updated implementation where owners are fetched from users collection

import 'package:flutter_test/flutter_test.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'lib/models/user_model.dart';
import 'lib/models/owner_profile_model.dart';
import 'lib/models/vehicle_model.dart';

void main() {
  group('Owner Search from Users Collection', () {
    late FakeFirebaseFirestore firestore;

    setUp(() async {
      firestore = FakeFirebaseFirestore();
      
      // Create test users with role='owner'
      await firestore.collection('users').doc('owner1').set({
        'uid': 'owner1',
        'email': 'ahmed.hassan@example.com',
        'fullName': 'Ahmed Hassan',
        'phoneNumber': '+971501234567',
        'role': 'owner',
        'status': 'approved',
        'isVerified': true,
        'createdAt': Timestamp.now(),
        'lastLogin': Timestamp.now(),
      });

      await firestore.collection('users').doc('owner2').set({
        'uid': 'owner2',
        'email': 'sarah.mahmoud@example.com',
        'fullName': 'Sarah Al-Mahmoud',
        'phoneNumber': '+971507654321',
        'role': 'owner',
        'status': 'approved',
        'isVerified': true,
        'createdAt': Timestamp.now(),
        'lastLogin': Timestamp.now(),
      });

      // Create test vehicles linked to owners
      await firestore.collection('vehicles').doc('vehicle1').set({
        'vehicleId': 'vehicle1',
        'ownerId': 'owner1',
        'brand': 'Toyota',
        'model': 'Hiace',
        'year': 2023,
        'color': 'White',
        'licensePlate': 'D-12345',
        'status': 'available',
        'assignedDriverId': null,
        'createdAt': Timestamp.now(),
      });

      await firestore.collection('vehicles').doc('vehicle2').set({
        'vehicleId': 'vehicle2',
        'ownerId': 'owner2',
        'brand': 'Mercedes',
        'model': 'Sprinter',
        'year': 2024,
        'color': 'Silver',
        'licensePlate': 'D-11111',
        'status': 'available',
        'assignedDriverId': null,
        'createdAt': Timestamp.now(),
      });
    });

    test('should fetch owners from users collection with role filter', () async {
      // Test querying users with role='owner'
      final query = await firestore
          .collection('users')
          .where('role', isEqualTo: 'owner')
          .get();

      expect(query.docs.length, equals(2));
      
      final owners = query.docs.map((doc) {
        final userModel = UserModel.fromMap(doc.data());
        return userModelToOwnerProfile(userModel);
      }).toList();

      expect(owners.length, equals(2));
      expect(owners.any((o) => o.name == 'Ahmed Hassan'), isTrue);
      expect(owners.any((o) => o.name == 'Sarah Al-Mahmoud'), isTrue);
    });

    test('should fetch vehicles for each owner', () async {
      // Test vehicle fetching for owner1
      final vehiclesQuery = await firestore
          .collection('vehicles')
          .where('ownerId', isEqualTo: 'owner1')
          .where('status', isEqualTo: 'available')
          .get();

      expect(vehiclesQuery.docs.length, equals(1));
      
      final vehicle = Vehicle.fromMap(vehiclesQuery.docs.first.data());
      expect(vehicle.brand, equals('Toyota'));
      expect(vehicle.model, equals('Hiace'));
      expect(vehicle.ownerId, equals('owner1'));
    });

    test('should convert UserModel to OwnerProfile correctly', () {
      final userModel = UserModel(
        uid: 'test123',
        email: 'test@example.com',
        fullName: 'Test Owner',
        phoneNumber: '+971501234567',
        role: UserRole.owner,
        status: UserStatus.approved,
        isVerified: true,
        createdAt: DateTime.now(),
      );

      final ownerProfile = userModelToOwnerProfile(userModel);

      expect(ownerProfile.uid, equals('test123'));
      expect(ownerProfile.name, equals('Test Owner'));
      expect(ownerProfile.email, equals('test@example.com'));
      expect(ownerProfile.phone, equals('+971501234567'));
      expect(ownerProfile.status, equals('approved'));
    });
  });
}

// Helper function to convert UserModel to OwnerProfile (matches the implementation)
OwnerProfile userModelToOwnerProfile(UserModel userModel) {
  return OwnerProfile(
    uid: userModel.uid,
    name: userModel.fullName,
    email: userModel.email,
    phone: userModel.phoneNumber ?? '',
    society: null,
    documents: {},
    status: userModel.status.toString().split('.').last,
    createdAt: userModel.createdAt,
  );
}