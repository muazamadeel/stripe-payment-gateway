# 💳 Stripe Payment Gateway Integration in Flutter

[![Flutter Version](https://img.shields.io/badge/Flutter-%E2%89%A5%203.0.0-02569B?logo=flutter&logoColor=white&style=for-the-badge)](https://flutter.dev)
[![Dart Version](https://img.shields.io/badge/Dart-%E2%89%A5%203.0.0-0175C2?logo=dart&logoColor=white&style=for-the-badge)](https://dart.dev)
[![Stripe SDK](https://img.shields.io/badge/Stripe-v10.0+-635BFF?logo=stripe&logoColor=white&style=for-the-badge)](https://stripe.com)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey?style=for-the-badge)](#)

A beautiful, premium, and fully production-ready Stripe Payment Gateway Integration built with Flutter. This project demonstrates how to securely process card payments using the modern Stripe Payment Sheet SDK, handle environment variables, and ensure smooth checkout experiences on both Android and iOS devices.

---

## ✨ Features

- **⚡ Instant Payment Sheet Integration**: Seamlessly initializes and presents the native Stripe checkout sheet.
- **🛡️ Secure Key Management**: Integrates `flutter_dotenv` to load sensitive API keys from local asset environment configuration, avoiding hardcoding.
- **🎨 Modern and Harmonies UI**: Features a clean and interactive screen to specify custom payment amounts with intuitive loaders and dialogue notifications.
- **📱 Fully Responsive Design**: Adapts beautifully to various screen sizes and resolutions across both iOS and Android devices.
- **⚙️ High-Performance Kotlin & Java Configuration**: Leverages high-compatibility Kotlin v2.3.0 & optimized JVM parameters suitable for modern enterprise environments.

---

## 🛠️ Architecture & Tech Stack

This project is built using:
* **Flutter SDK**: A cross-platform framework for building beautiful native apps.
* **`flutter_stripe`**: The official Stripe SDK wrapper for Flutter.
* **`flutter_dotenv`**: To securely load keys from an `.env` configuration file.
* **`http`**: To seamlessly communicate with Stripe backend APIs.

```mermaid
graph TD
    A[StripePaymentScreen] -->|1. Enter Amount & Pay| B[StripeService]
    B -->|2. Create Payment Intent| C[Stripe REST API]
    C -->|3. Client Secret| B
    B -->|4. Init Payment Sheet| D[Stripe SDK Native]
    D -->|5. Present Payment Sheet| E[User Interaction & Secure Pay]
    E -->|6. Payment Confirmation| A
```

---

## 🚀 Getting Started

### 📋 Prerequisites

Before you start, ensure you have:
* Flutter SDK installed (`>= 3.0.0`).
* A Stripe Developer Account (to retrieve your **Publishable Key** and **Secret Key**).
* An Android device/emulator (with Google Play Services) or an iOS simulator.

### 🔌 Setup Guide

#### 1. Clone & Fetch Dependencies
Clone the repository and run pub get to install all required dependencies:
```bash
git clone https://github.com/muazamadeel/stripe-payment-gateway.git
cd stripe-payment-gateway
flutter pub get
```

#### 2. Configure Environment Variables
Create an `.env` file under the `assets` folder:
```bash
mkdir assets
touch assets/.env
```
Inside the `assets/.env` file, add your Stripe test credentials:
```env
STRIPE_PUBLISHABLE_KEY=pk_test_yourPublishableKeyHere
STRIPE_SECRET_KEY=sk_test_yourSecretKeyHere
```

> [!IMPORTANT]
> Never commit your actual live keys to any public GitHub repository. Ensure `.env` is ignored by your VCS in production!

#### 3. Platform Configurations

##### **Android Setup**
Update your `/android/app/src/main/AndroidManifest.xml` to use the correct theme for the Stripe Payment Sheet. Ensure the application is wrapped in a Material Theme (such as `Theme.MaterialComponents.Light.NoActionBar` or `Theme.AppCompat` style):
```xml
<activity
    android:name=".MainActivity"
    android:theme="@style/Theme.AppCompat.Light.NoActionBar"
    ... >
```

Ensure your `MainActivity` extends `FlutterFragmentActivity` instead of `FlutterActivity` inside `/android/app/src/main/kotlin/.../MainActivity.kt` to support native biometric/card scanning components.

---

## 📂 Project Structure

```text
lib/
├── main.dart                  # App initialization, loads .env, configures Stripe publishable key
├── stripepaymentscreen.dart   # Interactive User Interface for entering amount & displaying Sheet
└── stripeservice.dart         # Dedicated API client communicating with Stripe PaymentIntent endpoints
assets/
└── .env                       # Local environment variables containing Stripe Credentials (gitignored)
```

---

## 💳 Payment Flow Demo

1. **Enter Amount**: Provide the amount (e.g. `10` USD) on the Payment screen.
2. **Launch Sheet**: Press **Pay Now** to generate a secure PaymentIntent from Stripe servers.
3. **Checkout**: Enter test card numbers (e.g., `4242 4242 4242 4242`) in the native Stripe Bottom Sheet.
4. **Success notification**: A premium Dialog box triggers, validating the payment state immediately.

---

## 🤝 Contribution Guidelines

Contributions are welcome! If you encounter any bugs, feel free to open an issue or submit a pull request:
1. Fork the repository.
2. Create your feature branch (`git checkout -b feature/AmazingFeature`).
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to the branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request.

---

## 📄 License

Distributed under the MIT License. See [LICENSE](LICENSE) for more information.

Developed with ❤️ by [Muazam Adeel](https://github.com/muazamadeel).
