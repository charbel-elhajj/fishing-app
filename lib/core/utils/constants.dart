import 'dart:ui';

const supportedCountries = ['FR', 'IT', 'BE'];

const currencies = {
  'FR': '€',
  'IT': '€',
  'BE': '€',
};

const cguUrl = 'https://www.google.com';
const privacyPolicyUrl = 'https://www.google.com';

const defaultDialCode = '33';

const defaultCountryCode = 'FR';
const defaultLocale = Locale('en');

const supportedLocales = [
  Locale('fr'),
  Locale('en'),
];

const registrationUrl =
    '$issuer/protocol/openid-connect/registrations?client_id=$clientId&response_type=code&scope=openid%20profile%20email&redirect_uri=$redirectUri';
const clientId = 'mobile-app'; // Updated client ID
const redirectUri = 'com.clickandfish.clickandfish:/oauth2redirect'; // Your redirect URI
const issuer = 'http://localhost:8180/realms/MobileAppRealm'; // Your Keycloak issuer URL

const scopes = ['openid', 'profile', 'email']; // Scopes required
const discoveryUrl = '$issuer/.well-known/openid-configuration';
