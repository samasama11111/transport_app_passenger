# Live Bus Tracking Test Data Setup

## Required Test Data for Live Bus Tracking

### 1. Routes Collection

**Document ID:** `route_test_1`
```json
{
  "routeId": "route_test_1",
  "driverId": "driver_user_test",
  "vehicleId": "vehicle_test_1",
  "name": "Dubai Mall Route",
  "status": "active",
  "startPoint": {
    "latitude": 25.276987,
    "longitude": 55.296249
  },
  "endPoint": {
    "latitude": 25.197197,
    "longitude": 55.274376
  },
  "startAddress": "Business Bay Metro Station",
  "endAddress": "Dubai Mall",
  "routePath": [
    {
      "latitude": 25.276987,
      "longitude": 55.296249,
      "address": "Business Bay Metro Station"
    },
    {
      "latitude": 25.197197,
      "longitude": 55.274376,
      "address": "Dubai Mall"
    }
  ],
  "createdAt": "2025-01-15T10:00:00Z"
}
```

**Document ID:** `route_test_2`
```json
{
  "routeId": "route_test_2",
  "driverId": "driver_user_test2",
  "vehicleId": "vehicle_test_2",
  "name": "Mall of Emirates Route",
  "status": "active",
  "startPoint": {
    "latitude": 25.276987,
    "longitude": 55.296249
  },
  "endPoint": {
    "latitude": 25.118467,
    "longitude": 55.200371
  },
  "startAddress": "Business Bay Metro Station",
  "endAddress": "Mall of Emirates",
  "routePath": [
    {
      "latitude": 25.276987,
      "longitude": 55.296249,
      "address": "Business Bay Metro Station"
    },
    {
      "latitude": 25.118467,
      "longitude": 55.200371,
      "address": "Mall of Emirates"
    }
  ],
  "createdAt": "2025-01-15T10:30:00Z"
}
```

### 2. Route Sessions Collection (LIVE DATA)

**Document ID:** `session_test_1`
```json
{
  "sessionId": "session_test_1",
  "routeId": "route_test_1",
  "driverId": "driver_user_test",
  "vehicleId": "vehicle_test_1",
  "status": "active",
  "startTime": "2025-01-15T12:00:00Z",
  "endTime": null,
  "totalDistance": 15000,
  "duration": 1800,
  "positions": [
    {
      "latitude": 25.276987,
      "longitude": 55.296249,
      "timestamp": "2025-01-15T12:00:00Z",
      "accuracy": 5.0,
      "speed": 0.0,
      "heading": 0.0
    },
    {
      "latitude": 25.250000,
      "longitude": 55.285000,
      "timestamp": "2025-01-15T12:15:00Z",
      "accuracy": 3.0,
      "speed": 15.0,
      "heading": 180.0
    },
    {
      "latitude": 25.220000,
      "longitude": 55.275000,
      "timestamp": "2025-01-15T12:30:00Z",
      "accuracy": 4.0,
      "speed": 12.0,
      "heading": 190.0
    }
  ]
}
```

**Document ID:** `session_test_2`
```json
{
  "sessionId": "session_test_2",
  "routeId": "route_test_2",
  "driverId": "driver_user_test2",
  "vehicleId": "vehicle_test_2",
  "status": "active",
  "startTime": "2025-01-15T12:30:00Z",
  "endTime": null,
  "totalDistance": 8000,
  "duration": 900,
  "positions": [
    {
      "latitude": 25.276987,
      "longitude": 55.296249,
      "timestamp": "2025-01-15T12:30:00Z",
      "accuracy": 5.0,
      "speed": 0.0,
      "heading": 0.0
    },
    {
      "latitude": 25.200000,
      "longitude": 55.250000,
      "timestamp": "2025-01-15T12:45:00Z",
      "accuracy": 3.0,
      "speed": 20.0,
      "heading": 220.0
    },
    {
      "latitude": 25.150000,
      "longitude": 55.210000,
      "timestamp": "2025-01-15T13:00:00Z",
      "accuracy": 4.0,
      "speed": 18.0,
      "heading": 230.0
    }
  ]
}
```

### 3. Users Collection (Drivers)

**Document ID:** `driver_user_test`
```json
{
  "uid": "driver_user_test",
  "email": "driver1@example.com",
  "fullName": "Mohammed Ali",
  "phoneNumber": "+971501111111",
  "role": "driver",
  "status": "approved",
  "isVerified": true,
  "createdAt": "2025-01-15T09:00:00Z",
  "lastLogin": "2025-01-15T12:00:00Z"
}
```

**Document ID:** `driver_user_test2`
```json
{
  "uid": "driver_user_test2",
  "email": "driver2@example.com",
  "fullName": "Ahmed Khalil",
  "phoneNumber": "+971502222222",
  "role": "driver",
  "status": "approved",
  "isVerified": true,
  "createdAt": "2025-01-15T09:30:00Z",
  "lastLogin": "2025-01-15T12:30:00Z"
}
```

### 4. Vehicles Collection (Updated)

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
  "type": "bus",
  "status": "inService",
  "assignedDriverId": "driver_user_test",
  "capacity": 14,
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
  "type": "van",
  "status": "inService",
  "assignedDriverId": "driver_user_test2",
  "capacity": 12,
  "createdAt": "2025-01-15T10:45:00Z"
}
```

## Setup Instructions

1. **Add all data to Firestore** in Firebase Console
2. **Update timestamps** to current time for active sessions
3. **Test live tracking** by setting destination near Dubai Mall or Mall of Emirates
4. **Verify real-time updates** by updating position data in routeSessions

## Expected Behavior

- Live Bus Tracking should show 2 active buses on the map
- Buses should appear near the coordinates specified in positions array
- Destination selection near Dubai Mall should find both buses
- ETA and seat availability should be calculated correctly