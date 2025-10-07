# Test Data Setup for Updated Owner Search

## Required Firestore Data

### 1. Users Collection (Source of Truth for Owners)

**Document ID:** `owner_user_test`
```json
{
  "uid": "owner_user_test",
  "email": "ahmed.hassan@example.com",
  "fullName": "Ahmed Hassan",
  "phoneNumber": "+971501234567",
  "role": "owner",
  "status": "approved",
  "isVerified": true,
  "createdAt": "2025-01-15T10:00:00Z",
  "lastLogin": "2025-01-15T12:00:00Z"
}
```

**Document ID:** `owner_user_test2`
```json
{
  "uid": "owner_user_test2",
  "email": "sarah.mahmoud@example.com",
  "fullName": "Sarah Al-Mahmoud",
  "phoneNumber": "+971507654321",
  "role": "owner", 
  "status": "approved",
  "isVerified": true,
  "createdAt": "2025-01-15T11:00:00Z",
  "lastLogin": "2025-01-15T13:00:00Z"
}
```

### 2. Vehicles Collection (Linked to Users)

**Document ID:** `vehicle_test_1`
```json
{
  "vehicleId": "vehicle_test_1",
  "ownerId": "owner_user_test",
  "brand": "Toyota",
  "model": "Hiace",
  "year": 2023,
  "color": "White",
  "licensePlate": "D-12345",
  "status": "available",
  "assignedDriverId": null,
  "createdAt": "2025-01-15T10:30:00Z"
}
```

**Document ID:** `vehicle_test_2`
```json
{
  "vehicleId": "vehicle_test_2",
  "ownerId": "owner_user_test",
  "brand": "Nissan", 
  "model": "Urvan",
  "year": 2022,
  "color": "Blue",
  "licensePlate": "D-67890",
  "status": "available",
  "assignedDriverId": null,
  "createdAt": "2025-01-15T10:45:00Z"
}
```

**Document ID:** `vehicle_test_3`
```json
{
  "vehicleId": "vehicle_test_3",
  "ownerId": "owner_user_test2",
  "brand": "Mercedes",
  "model": "Sprinter", 
  "year": 2024,
  "color": "Silver",
  "licensePlate": "D-11111",
  "status": "available",
  "assignedDriverId": null,
  "createdAt": "2025-01-15T11:15:00Z"
}
```

## Required Firestore Indexes

The following composite indexes need to be created in Firebase Console:

1. **users** collection:
   - `role` (Ascending) + `fullName` (Ascending)
   - `role` (Ascending) + `phoneNumber` (Ascending)

2. **vehicles** collection:
   - `ownerId` (Ascending) + `status` (Ascending)

3. **vehicle_requests** collection:
   - `driverId` (Ascending) + `status` (Ascending)
   - `ownerId` (Ascending) + `status` (Ascending)

## Testing Steps

1. **Create the test data** in Firebase Console → Firestore Database → Data
2. **Deploy the updated rules** and indexes
3. **Test owner search** by searching for "Ahmed" or "Sarah"
4. **Verify vehicle display** shows correct vehicles for each owner
5. **Test vehicle request** workflow

## Expected Behavior

- Search "Ahmed" → Shows "Ahmed Hassan" with 2 vehicles (Toyota Hiace, Nissan Urvan)
- Search "Sarah" → Shows "Sarah Al-Mahmoud" with 1 vehicle (Mercedes Sprinter)
- Search "+97150" → Shows both owners
- Vehicle requests create documents in `vehicle_requests` collection