# Register & Login App - Practice
It's an app for user registration, login, and profile viewing. It uses a clean architecture approach.

It's for practice purposes only. An app to practice login and register with **Api Rest, Bloc, Dio** and **Clean Architecture**.


## ✅ Features
- Sign up
- Login
- Mostrar perfil de usuario autenticado

## ⚙️ Tech Stack
- flutter 3.7 
- bloc: ^9.2.1 
- flutter_bloc: ^9.1.1 
- dio: ^5.9.2 
- get_it: ^9.2.1 
- dartz: ^0.10.1 
- logger: ^2.7.0 
- shared_preferences: 2.3.2


## 💾 Installation

Install and run

1. Clone and move to folder
```bash
$ git clone git@github.com:abrahamuchos/register-login-practice
$ cd register-login-practice
```

2. Install dependencies
```bash
$  flutter pub get
```

3. Update base url api  in `lib/core/constants/api_urls.dart`

`static const baseURL = 'http://your-api-url/api/v1';`


4. Run dev `flutter run`

If you encounter issues, run `flutter doctor` to check for missing dependencies or configuration errors.


_This is based on FlutterGuys' practices. Here are their repositories_:<br>
[Register & Login - Flutter Guys](https://www.youtube.com/watch?v=UgCSVffNvqQ)
[Flutter-Register-Login - GitHub/mahdinazmi](https://github.com/mahdinazmi/Flutter-Register-Login)<br>
[Backend-Register-Login - GitHub/mahdinazmi](https://github.com/mahdinazmi/Backend-Register-Login/)

## 📄 Docs
This repository is based on a Flutter Guys course. However, it has modifications. We used our own backend called Restaurat API (it's in the links section).

The idea was to use BLoC, Cubit, Dio, and Clean Architecture for login and registration.
This is not complete and lacks error handling. It is for practical purposes only.

The requests and sample responses are located in `docs/http`

## 🔗 Links
[Repository](https://github.com/abrahamuchos/register-login-practice)<br>
[Restaurant API - feature_auth - GitHub/abrahamuchos](https://github.com/abrahamuchos/restaurant-tdd-api/tree/feature_auth)


## 📷 Screenshot
<img src="docs/screenshots/login_screenshot_20260701_115224.png" width="300"/>
<img src="docs/screenshots/signup_screenshot_20260701_115056.png" width="300"/>
<img src="docs/screenshots/splash_screenshot.png" width="300"/>


## 🧑‍💻 Authors

- [@abrahamuchos](https://github.com/abrahamuchos)
- [Contact mail](mailto:abrahmuchos@gmail.com)