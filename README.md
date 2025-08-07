# Flutter UXCam SDK Demo - CryptoCard Wallet App

A comprehensive demonstration of the **Flutter UXCam SDK** integration showcasing advanced analytics, privacy protection, and session management capabilities in a cryptocurrency wallet application.

## 🎯 Demo Overview

This project demonstrates a complete UXCam integration with a focus on:

- **Screen Analytics & Navigation Tracking**
- **Privacy Protection & PII Occlusion**
- **Advanced Session Management**
- **Comprehensive Debug Logging**

## 📱 App Features

### Dashboard Tab

- Portfolio overview with total balance
- Recent transactions display
- Quick action buttons (Send, Receive, Buy, Sell)

### Security Tab ⚠️ **Ultra-Sensitive**

- 12-word recovery passphrase management
- **Advanced UXCam Security Implementation**

### Portfolio Tab

- Holdings view with crypto asset details
- Transaction history with buy/sell records
- Financial data with percentage changes

### Settings Tab

- User profile and preferences
- App configuration options

## 🎥 UXCam SDK Integration Capabilities

### 1. **Screen Analytics & Tagging**

```dart
FlutterUxcam.tagScreenName("Dashboard Tab");
FlutterUxcam.tagScreenName("Security Tab");
FlutterUxcam.tagScreenName("Portfolio - Holdings");
FlutterUxcam.tagScreenName("Portfolio - Transactions");
```

**What it does:**

- Manual screen tagging for accurate user journey tracking
- Tab-level navigation analytics
- Sub-screen tracking within Portfolio tabs
- Route-based navigation monitoring

### 2. **Privacy Protection & PII Occlusion**

#### **Sensitive Data Occlusion**

```dart
OccludeWrapper(
  child: Text('\$${totalValue.toStringAsFixed(2)}'),
)
```

**Protected Elements:**

- Login credentials (username/password fields)
- Portfolio values and crypto balances
- Transaction amounts and dollar values
- Percentage gains/losses

#### **Screen-Level Blur Protection**

```dart
FlutterUXBlur passphraseBlur = FlutterUXBlur(
  blurRadius: 10,
  blurType: BlurType.gaussian,
  hideGestures: true,
  screens: ["Security Tab"],
);
```

**Security Tab Behavior:**

- **Entire screen is blurred at all times** when Security Tab is visible
- Protects ultra-sensitive recovery passphrase from screen recordings
- Gesture tracking disabled for maximum privacy

### 3. **Advanced Session Management**

#### **Automatic Session Cancellation**

```dart
void _togglePassphrase() {
  if (_isPassphraseVisible) {
    FlutterUxcam.cancelCurrentSession(); // Critical security action
  }
}
```

**Security Protocol:**

- Any active recording session is **immediately canceled** when user reveals passphrase
- No recovery possible - entire session data is discarded
- Prevents sensitive seed phrase from being captured in any form

### 4. **SDK Configuration**

```dart
FlutterUxConfig config = FlutterUxConfig(
  userAppKey: dotenv.env['UXCAM_APP_KEY'],
  enableAutomaticScreenNameTagging: false, // Manual control
  enableIntegrationLogging: true,          // Debug logging
  occlusions: [passphraseBlur],           // Privacy protection
);
```

**Configuration Features:**

- Secure API key management via environment variables
- Manual screen tagging for precise control
- Comprehensive occlusion setup
- Debug logging enabled for development

### 5. **Comprehensive Debug Logging System**

Custom debug logger with categorized output:

- 🎥 **Initialization**: SDK startup and configuration
- 📱 **Screen Navigation**: Route changes and screen tagging
- 🗂️ **Tab Navigation**: Tab switches with context
- 🔐 **Security Events**: Critical security operations
- 🙈 **Occlusion**: Privacy protection events
- 📹 **Session Management**: Session control operations

IMPORTANT: In order to check cancelled session output logs, please run the app from XCode or Android Studio and check the logs there after having enabled integration logging (on in this project already)

## 🔒 Security Tab - Advanced Demo

The **Security Tab** demonstrates the most advanced UXCam security features:

### **Visual Protection**

- Screen is **completely blurred** when tab is accessed
- Blur remains active throughout entire session on this screen
- 10px Gaussian blur with gesture hiding enabled

### **Session Cancellation Protocol**

1. User navigates to Security Tab → Screen blur activates
2. User clicks "Show Passphrase" button → **Immediate session cancellation**
3. Current recording session is terminated and data discarded
4. Debug logs capture the security event with timestamps

### **Debug Output Example**

```
[Debug logs will be inserted here showing the complete flow]
```

## 🛠️ Technical Implementation

### **Environment Setup**

- Secure API key storage in `.env` file
- Gitignore protection prevents key exposure
- Environment variable loading with flutter_dotenv

### **Route Observation**

- Custom UXCamRouteObserver for navigation tracking
- Automatic screen tagging on route changes
- Comprehensive navigation event logging

### **Widget-Level Integration**

- OccludeWrapper components for sensitive data
- Manual screen tagging at appropriate lifecycle points
- Session management tied to user interactions

## 📊 Analytics Captured

### **User Journey Analytics**

- Login → Main App navigation flow
- Tab switching patterns and frequency
- Time spent on each screen/tab
- Portfolio sub-tab usage (Holdings vs Transactions)

### **Security Analytics**

- Security tab access frequency
- Passphrase reveal events (with session cancellation)
- Security protocol trigger events

### **Privacy Compliance**

- All financial data automatically occluded
- Login credentials protected
- Ultra-sensitive data (passphrase) triggers session termination

## 🚀 Getting Started

1. **Clone the repository**
2. **Create `.env` file** with your UXCam API key:
   ```
   UXCAM_APP_KEY=your_uxcam_api_key_here
   ```
3. **Install dependencies**: `flutter pub get`
4. **Run the app**: `flutter run`

## 📝 Demo Flow

1. **Login Screen** → Credential input with PII protection
2. **Dashboard Tab** → Portfolio overview with financial data occlusion
3. **Portfolio Tab** → Holdings and transactions with comprehensive data protection
4. **Security Tab** → **Screen blur + session cancellation demo**
5. **Settings Tab** → Basic configuration options

## 🎯 Key Takeaways

This demo showcases Flutter UXCam's enterprise-grade capabilities:

- **Privacy-First Analytics** with comprehensive PII protection
- **Advanced Security Controls** including session cancellation
- **Granular Control** over screen tagging and data collection
- **Production-Ready Integration** with secure configuration management

Perfect for applications handling sensitive financial, healthcare, or personal data requiring maximum privacy protection while maintaining valuable user experience analytics.
