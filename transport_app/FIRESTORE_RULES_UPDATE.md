# Firestore Security Rules Update Guide

## Issue
The current Firestore security rules are causing permission-denied errors when:
- Drivers try to access their routes
- Passengers try to book routes (create bookings)
- Real-time updates between passengers and drivers fail

## Solution
You need to update your Firestore security rules in the Firebase Console to include the new bookings collection and proper permissions.

## Steps to Update Rules

1. **Open Firebase Console**
   - Go to https://console.firebase.google.com/
   - Select your project

2. **Navigate to Firestore Database**
   - Click on "Firestore Database" in the left sidebar
   - Click on the "Rules" tab

3. **Replace the Current Rules**
   Replace your current rules with the following:

```javascript
rules_version = '2';

service cloud.firestore {
  match /databases/{database}/documents {
    // Allow users to access their own documents only
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }

    // Allow drivers to access their own documents only
    match /drivers/{driverId} {
      allow read, write: if request.auth != null && request.auth.uid == driverId;
    }

    // Routes collection - allow drivers to manage their routes and passengers to read all routes
    match /routes/{routeId} {
      // Allow drivers to create, read, update, and delete their own routes
      allow create: if request.auth != null && 
        request.resource.data.driverId == request.auth.uid;
      
      allow read, update, delete: if request.auth != null && 
        resource.data.driverId == request.auth.uid;
      
      // Allow all authenticated users (passengers) to read routes for route selection
      allow read: if request.auth != null;
    }

    // Bookings collection - allow passengers and drivers to manage their bookings
    match /bookings/{bookingId} {
      // Allow passengers to create bookings for themselves
      allow create: if request.auth != null && 
        request.resource.data.passengerId == request.auth.uid;
      
      // Allow passengers to read and update their own bookings
      allow read, update: if request.auth != null && 
        resource.data.passengerId == request.auth.uid;
      
      // Allow drivers to read and update bookings for their routes
      allow read, update: if request.auth != null && 
        resource.data.driverId == request.auth.uid;
    }
  }
}
```

4. **Publish the Rules**
   - Click the "Publish" button to deploy the new rules
   - Wait for the rules to be deployed (usually takes a few seconds)

## What This Fixes

- **Driver Access**: Drivers can now properly create, read, update, and delete their own routes
- **Passenger Access**: Passengers can read all routes for route selection
- **Booking System**: Passengers can create bookings and both passengers and drivers can manage them
- **Security**: Maintains proper security by ensuring users can only modify their own data

## Key Changes from Previous Rules

1. **Simplified Route Access**: Removed complex conditional logic that was causing permission issues
2. **Dual Read Permission**: Routes can be read both by their owner (driver) and by any authenticated user (passenger)
3. **Clear Separation**: Separate rules for create vs read/update/delete operations
4. **Bookings Collection**: Added comprehensive rules for the bookings collection

## Important Notes
- Make sure you're signed in to the correct Firebase project
- The rules will take effect immediately after publishing
- Test your app after updating the rules to ensure everything works correctly
- The new rules include support for the bookings collection which enables passenger route selection

## Testing
After updating the rules:
1. **Driver functionality:**
   - Try creating a new route as a driver
   - Try accessing existing routes
   - Check if real-time booking notifications appear
   - Test accepting/declining passenger bookings

2. **Passenger functionality:**
   - Check if passengers can view available routes
   - Test route selection and booking creation
   - Verify that booking confirmations appear
   - Check if route tracking works

3. **Real-time updates:**
   - Verify that passenger bookings appear on driver dashboard
   - Test that booking status updates sync between passenger and driver
   - Check console logs for any permission errors

If you still encounter issues, check the Firebase Console logs and browser console for any error messages.

After updating these rules, both the driver route loading and passenger route display should work correctly.