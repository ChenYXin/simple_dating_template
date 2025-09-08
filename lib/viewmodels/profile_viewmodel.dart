import 'package:flutter/material.dart';
import '../models/user_model.dart';

/// Profile page view model
class ProfileViewModel extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;

  /// Initialize data
  void initData() {
    _isLoading = true;
    notifyListeners();

    // Mock current user data
    _currentUser = UserModel(
      id: 'current_user',
      name: 'Rahul',
      age: 26,
      imageUrl: 'https://picsum.photos/400/600?random=19',
      bio: 'Software engineer, love traveling and photography',
      isOnline: true,
      isVerified: true,
      location: 'New York',
    );

    _isLoading = false;
    notifyListeners();
  }

  /// Edit profile
  void editProfile() {
    // Here you can navigate to edit profile page
    print('Edit profile');
  }

  /// View settings
  void viewSettings() {
    // Here you can navigate to settings page
    print('View settings');
  }

  /// View about
  void viewAbout() {
    // Here you can navigate to about page
    print('View about');
  }

  /// Logout
  void logout() {
    // Here you can handle logout logic
    print('Logout');
  }
}
