import 'package:flutter/material.dart';

const kPrimaryTeal = Color(0xFF00B4BF); // primary (app bar, accents)
const kButtonBlue = Color(0xFF004961); // all main buttons
const kBg = Color(0xFFF7F7F7);
const kText = Color(0xFF111111);
const kTextMuted = Color(0xFF6B6B6B);

// Image assets (added in assets/images via project files below)
const kHeaderImageLoginAsset = 'assets/images/header-language.png';
const kHeaderImageLanguageAsset = 'assets/images/header-language.png';
const kSplashImageAsset = 'assets/images/splash.png';

// Reference images (kept as assets for parity with request; not required by UI)
const kHomeRefAsset = 'assets/images/home-ref.png';
const kLogoutPopupRefAsset = 'assets/images/logout-popup-ref.png';
const kSignupRefAsset = 'assets/images/signup-ref.png';

// API
const kApiBase = 'https://app.happystories.io';
const kLoginPath = '/api/V1/login';

// Header images (use user-provided Source URLs)
const kHeaderLoginUrl = 'https://hebbkx1anhila5yf.public.blob.vercel-storage.com/image-VP9dn320XhKLbgJv9B3N46euDDBW6j.png';
const kHeaderLanguageUrl = 'https://hebbkx1anhila5yf.public.blob.vercel-storage.com/image-Fc9EtO3Dg1FIjy542VFQPUtjWVWH7k.png';
// Splash can reuse the language header until you provide a dedicated PNG
const kSplashUrl = kHeaderLanguageUrl;

// Pref keys
const kPrefsAuthToken = 'auth_token';
const kPrefsLanguage = 'language_code';
