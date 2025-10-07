# Firestore Indexes Deployment Guide

## Overview
This guide explains how to deploy the required Firestore composite indexes for the Transport App to resolve query performance issues and index errors.

## Required Indexes

The app requires the following composite indexes for optimal performance:

### Bookings Collection
1. **Passenger Bookings Query**: `passengerId` (ASC) + `bookingTime` (DESC)
   - Used by: `getPassengerBookings()`, `getPassengerBookingsStream()`
   - Purpose: Get bookings for a specific passenger ordered by booking time

2. **Driver Bookings Query**: `driverId` (ASC) + `bookingTime` (DESC)
   - Used by: `getDriverBookings()`, `getDriverBookingsStream()`
   - Purpose: Get bookings for a specific driver ordered by booking time

3. **Route Bookings Query**: `routeId` (ASC) + `bookingTime` (DESC)
   - Used by: `getRouteBookings()`
   - Purpose: Get all bookings for a specific route ordered by booking time

### Routes Collection
4. **Driver Routes Query**: `driverId` (ASC) + `createdAt` (DESC)
   - Used by: `getDriverRoutes()`, `getDriverRoutesStream()`
   - Purpose: Get routes for a specific driver ordered by creation time

## Deployment Methods

### Method 1: Firebase CLI (Recommended)

1. **Install Firebase CLI** (if not already installed):
   ```bash
   npm install -g firebase-tools
   ```

2. **Login to Firebase**:
   ```bash
   firebase login
   ```

3. **Initialize Firebase in your project** (if not already done):
   ```bash
   firebase init firestore
   ```
   - Select your Firebase project
   - Accept default Firestore rules file
   - Accept default Firestore indexes file

4. **Replace the generated firestore.indexes.json** with our custom one:
   - The `firestore.indexes.json` file in this directory contains all required indexes

5. **Deploy the indexes**:
   ```bash
   firebase deploy --only firestore:indexes
   ```

6. **Wait for deployment**:
   - Index creation can take several minutes to hours depending on existing data
   - Monitor progress in Firebase Console > Firestore Database > Indexes

### Method 2: Firebase Console (Manual)

1. **Open Firebase Console**:
   - Go to https://console.firebase.google.com/
   - Select your project

2. **Navigate to Firestore Database**:
   - Click "Firestore Database" in the left sidebar
   - Click the "Indexes" tab

3. **Create Composite Indexes**:
   Click "Create Index" and add each of the following:

   **Index 1: Passenger Bookings**
   - Collection ID: `bookings`
   - Fields:
     - `passengerId`: Ascending
     - `bookingTime`: Descending
   - Query scope: Collection

   **Index 2: Driver Bookings**
   - Collection ID: `bookings`
   - Fields:
     - `driverId`: Ascending
     - `bookingTime`: Descending
   - Query scope: Collection

   **Index 3: Route Bookings**
   - Collection ID: `bookings`
   - Fields:
     - `routeId`: Ascending
     - `bookingTime`: Descending
   - Query scope: Collection

   **Index 4: Driver Routes**
   - Collection ID: `routes`
   - Fields:
     - `driverId`: Ascending
     - `createdAt`: Descending
   - Query scope: Collection

## Verification

After deploying indexes:

1. **Check Index Status**:
   - Go to Firebase Console > Firestore Database > Indexes
   - Ensure all indexes show "Enabled" status

2. **Test App Functionality**:
   - Driver dashboard should load routes without errors
   - Passenger booking creation should work smoothly
   - Real-time updates should function properly
   - No more "index not found" errors in console

3. **Monitor Performance**:
   - Queries should be significantly faster
   - Reduced Firestore read costs due to efficient indexing

## Troubleshooting

### Common Issues:

1. **"Index not found" errors persist**:
   - Wait longer for index creation to complete
   - Check Firebase Console for index status
   - Verify field names match exactly

2. **CLI deployment fails**:
   - Ensure you're logged into the correct Firebase account
   - Verify project ID in `.firebaserc` file
   - Check internet connection and Firebase CLI version

3. **Indexes taking too long to build**:
   - Large datasets can take hours to index
   - Consider testing with a smaller dataset first
   - Monitor progress in Firebase Console

## Important Notes

- **Cost Impact**: Composite indexes consume additional storage but improve query performance
- **Maintenance**: Indexes are automatically maintained as data changes
- **Deletion**: Only delete indexes if you're sure the queries are no longer needed
- **Testing**: Always test in a development environment before deploying to production

## Next Steps

After successful index deployment:
1. Test all booking and route operations
2. Monitor app performance and error logs
3. Consider adding additional indexes if new query patterns emerge
4. Document any custom queries that might need future indexing