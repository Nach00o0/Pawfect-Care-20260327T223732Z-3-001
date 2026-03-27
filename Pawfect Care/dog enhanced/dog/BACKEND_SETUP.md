# PawfectCare Backend Setup Guide

This guide will help you set up the backend services for email notifications and user authentication.

## 🚀 Firebase Setup

### 1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project"
3. Enter project name: `pawfect-care`
4. Enable Google Analytics (optional)
5. Create project

### 2. Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click **Get started**
3. Go to **Sign-in method** tab
4. Enable **Email/Password** provider
5. Configure authorized domains if needed

### 3. Create Firestore Database

1. Go to **Firestore Database**
2. Click **Create database**
3. Choose **Start in test mode** (for development)
4. Select a location for your database
5. Create database

### 4. Enable Cloud Messaging

1. Go to **Cloud Messaging**
2. No additional setup needed for basic functionality

## 📧 Email Service Setup

### Option 1: Gmail (Recommended for Development)

1. Enable 2-factor authentication on your Gmail account
2. Generate an App Password:
   - Go to Google Account settings
   - Security → 2-Step Verification → App passwords
   - Generate password for "Mail"
3. Set Firebase Functions config:
   ```bash
   firebase functions:config:set email.user="your-email@gmail.com"
   firebase functions:config:set email.password="your-app-password"
   ```

### Option 2: SendGrid (Production)

1. Create SendGrid account
2. Get API key
3. Update Firebase Functions config:
   ```bash
   firebase functions:config:set sendgrid.api_key="your-api-key"
   ```

## 🔧 Firebase Functions Setup

### 1. Install Firebase CLI

```bash
npm install -g firebase-tools
```

### 2. Login to Firebase

```bash
firebase login
```

### 3. Initialize Functions

```bash
cd dog/functions
npm install
```

### 4. Deploy Functions

```bash
firebase deploy --only functions
```

## 📱 Flutter App Configuration

### 1. Add Firebase to Flutter

1. Install Firebase CLI:
   ```bash
   npm install -g firebase-tools
   ```

2. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```

3. Configure Firebase for Flutter:
   ```bash
   flutterfire configure
   ```

### 2. Add Dependencies

Add these to your `pubspec.yaml`:

```yaml
dependencies:
  firebase_core: ^2.24.2
  firebase_auth: ^4.15.3
  cloud_firestore: ^4.13.6
  firebase_messaging: ^14.7.10
  firebase_storage: ^11.5.6
  firebase_analytics: ^10.7.4
  firebase_crashlytics: ^3.4.9
```

### 3. Platform Configuration

#### Android
- Add `google-services.json` to `android/app/`
- Update `android/build.gradle` and `android/app/build.gradle`

#### iOS
- Add `GoogleService-Info.plist` to `ios/Runner/`
- Update `ios/Runner/Info.plist`

#### Web
- Add Firebase config to `web/index.html`

## 🔔 Notification Features

### Email Notifications

The system sends email notifications for:

- **New Pet Available**: When a new pet is added to a shelter
- **Appointment Reminders**: 24 hours before appointments
- **Adoption Requests**: When someone requests to adopt a pet
- **Blog Updates**: When new blog posts are published

### Push Notifications

Push notifications are sent for:

- **New Pets**: Real-time notifications about new pets
- **Appointments**: Reminders and updates
- **Blog Posts**: New content notifications
- **Adoption Updates**: Status changes for adoption requests

## 🏗️ Database Schema

### Users Collection

```javascript
{
  uid: "user123",
  email: "user@example.com",
  name: "John Doe",
  phone: "+1234567890",
  role: "pet_owner", // pet_owner, veterinarian, shelter_admin
  emailVerified: true,
  fcmTokens: ["token1", "token2"],
  notificationSettings: {
    newPets: true,
    appointments: true,
    blogUpdates: true,
    emailNotifications: true
  },
  createdAt: timestamp,
  updatedAt: timestamp
}
```

### Pets Collection

```javascript
{
  shelterId: "shelter123",
  name: "Buddy",
  species: "Dog",
  breed: "Golden Retriever",
  age: 3,
  gender: "male",
  description: "Friendly and energetic dog",
  imageUrls: ["url1", "url2"],
  healthStatus: "healthy",
  temperament: "friendly",
  isAvailable: true,
  adoptionFee: 150.00,
  createdAt: timestamp,
  updatedAt: timestamp
}
```

### Notifications Collection

```javascript
{
  userId: "user123",
  title: "New Pet Available!",
  body: "Buddy (Dog) is now available for adoption",
  type: "new_pet",
  data: {
    petId: "pet123",
    petName: "Buddy",
    petType: "Dog"
  },
  read: false,
  createdAt: timestamp
}
```

## 🚀 Deployment

### 1. Deploy Firebase Functions

```bash
firebase deploy --only functions
```

### 2. Deploy Firestore Rules

```bash
firebase deploy --only firestore:rules
```

### 3. Deploy Storage Rules

```bash
firebase deploy --only storage
```

## 🔒 Security Rules

### Firestore Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Pets are readable by all authenticated users
    match /pets/{petId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && 
        get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'shelter_admin';
    }
    
    // Notifications are readable by the user they belong to
    match /notifications/{notificationId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
  }
}
```

## 🧪 Testing

### 1. Test Email Notifications

```bash
# Send test email
firebase functions:shell
> sendEmailNotification({
    email: "test@example.com",
    subject: "Test Email",
    body: "This is a test email"
  })
```

### 2. Test Push Notifications

```bash
# Send test push notification
firebase functions:shell
> sendPushNotification({
    userId: "user123",
    title: "Test Notification",
    body: "This is a test notification"
  })
```

## 📊 Monitoring

### 1. Firebase Console

- Monitor function executions
- View error logs
- Check email delivery status

### 2. Analytics

- Track notification open rates
- Monitor user engagement
- Analyze adoption patterns

## 🔧 Troubleshooting

### Common Issues

1. **Email not sending**: Check email service configuration
2. **Push notifications not working**: Verify FCM tokens
3. **Authentication errors**: Check Firebase Auth setup
4. **Database permission errors**: Review Firestore rules

### Debug Commands

```bash
# View function logs
firebase functions:log

# Test functions locally
firebase emulators:start --only functions

# Check configuration
firebase functions:config:get
```

## 📞 Support

For issues or questions:

1. Check Firebase Console for error logs
2. Review function execution logs
3. Verify configuration settings
4. Test with Firebase emulators

## 🎯 Next Steps

1. Set up monitoring and alerting
2. Implement advanced notification scheduling
3. Add analytics and reporting
4. Optimize for production scale
5. Add more notification types (SMS, etc.)

---

**Note**: This setup is for development. For production, ensure proper security rules, monitoring, and backup strategies are in place.
