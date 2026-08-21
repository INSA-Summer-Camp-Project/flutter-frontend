# ServiceHub Flutter Mobile Client

## Overview
This is the Flutter mobile client for the ServiceHub professional service marketplace, built according to the strict provided architecture constraints.

## Architecture
- **State Management:** Riverpod
- **Routing:** GoRouter
- **API Client:** Dio with interceptors for token refresh
- **Storage:** flutter_secure_storage
- **UI:** Material 3, adhering to provided specifications (Telegram Login, Role Selection, etc.)

## Important Limitations
As explicitly documented in the project specifications:
- The Telegram actual authentication backend endpoint was **unconfirmed**. The UI handles the loading and transitions, but requires the real backend contract to process the token.
- Dashboard stats, Payments, Reviews, and Users endpoints were **unconfirmed** and have not been fabricated with fake data. They return empty states or await proper API integration.

## Configuration & Run
Run the application specifying your backend API URL:
`flutter run --dart-define=API_BASE_URL=http://10.0.2.2:5000`
