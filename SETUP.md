# Quick Setup Guide

## 🚀 Get Started in 5 Minutes

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Configure Stripe Keys

**⚠️ IMPORTANT**: Replace the placeholder keys with your actual Stripe keys.

#### In `lib/main.dart`:

```dart
// Replace this line:
Stripe.publishableKey = 'pk_test_your_key_here';

// With your actual publishable key:
Stripe.publishableKey = 'pk_test_51ABC123...';
```

#### In `lib/services/stripe_service.dart`:

```dart
// Replace this line:
static const String _secretKey = 'sk_test_your_secret_key_here';

// With your actual secret key:
static const String _secretKey = 'sk_test_51ABC123...';
```

### 3. Run the App

```bash
flutter run
```

## 🔑 Get Your Stripe Keys

1. Go to [stripe.com](https://stripe.com) and create an account
2. Navigate to **Developers → API keys**
3. Copy your **Publishable key** (starts with `pk_test_`)
4. Copy your **Secret key** (starts with `sk_test_`)

## 🧪 Test the App

Use these test card numbers:

- **Success**: `4242 4242 4242 4242`
- **Decline**: `4000 0000 0000 0002`
- **Expired**: `4000 0000 0000 0069`

## 📱 Features to Try

- Enter payment amounts
- Select different currencies
- View payment history
- Test payment flow
- See success animations

## 🆘 Need Help?

- Check the main [README.md](README.md) for detailed documentation
- Ensure Flutter SDK version is 3.5.1+
- Make sure you have a stable internet connection
- Verify your Stripe keys are correct

---

**Happy coding! 🎉**
