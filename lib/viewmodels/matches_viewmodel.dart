import 'package:flutter/material.dart';
import '../models/user_model.dart';

/// Matches page view model
class MatchesViewModel extends ChangeNotifier {
  List<UserModel> _newMatches = [];
  List<UserModel> _allMatches = [];
  bool _isLoading = false;

  List<UserModel> get newMatches => _newMatches;
  List<UserModel> get allMatches => _allMatches;
  bool get isLoading => _isLoading;

  /// Initialize data
  void initData() {
    _isLoading = true;
    notifyListeners();

    // Mock new matches data
    _newMatches = [
      UserModel(
        id: '4',
        name: 'Emma',
        age: 24,
        imageUrl: 'https://picsum.photos/400/600?random=6',
        isOnline: true,
      ),
      UserModel(
        id: '5',
        name: 'Sophia',
        age: 26,
        imageUrl: 'https://picsum.photos/400/600?random=7',
        isOnline: false,
      ),
      UserModel(
        id: '6',
        name: 'Olivia',
        age: 22,
        imageUrl: 'https://picsum.photos/400/600?random=8',
        isOnline: true,
      ),
      UserModel(
        id: '7',
        name: 'Ava',
        age: 25,
        imageUrl: 'https://picsum.photos/400/600?random=9',
        isOnline: false,
      ),
      UserModel(
        id: '8',
        name: 'Isabella',
        age: 23,
        imageUrl: 'https://picsum.photos/400/600?random=10',
        isOnline: true,
      ),
    ];

    // Mock all matches data
    _allMatches = [
      UserModel(
        id: '9',
        name: 'Anika',
        age: 28,
        imageUrl: 'https://picsum.photos/400/600?random=11',
        isOnline: true,
      ),
      UserModel(
        id: '10',
        name: 'Shreya',
        age: 24,
        imageUrl: 'https://picsum.photos/400/600?random=12',
        isOnline: false,
      ),
      UserModel(
        id: '11',
        name: 'Lily',
        age: 26,
        imageUrl: 'https://picsum.photos/400/600?random=13',
        isOnline: true,
      ),
      UserModel(
        id: '12',
        name: 'Mona',
        age: 25,
        imageUrl: 'https://picsum.photos/400/600?random=14',
        isVerified: true,
        isOnline: false,
      ),
      UserModel(
        id: '13',
        name: 'Sonia',
        age: 27,
        imageUrl: 'https://picsum.photos/400/600?random=15',
        isOnline: true,
      ),
      UserModel(
        id: '14',
        name: 'Monika',
        age: 23,
        imageUrl: 'https://picsum.photos/400/600?random=16',
        isVerified: true,
        isOnline: false,
      ),
      UserModel(
        id: '15',
        name: 'Katrina',
        age: 29,
        imageUrl: 'https://picsum.photos/400/600?random=17',
        isOnline: true,
      ),
      UserModel(
        id: '16',
        name: 'Kiran',
        age: 24,
        imageUrl: 'https://picsum.photos/400/600?random=18',
        isOnline: false,
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  /// Start chat
  void startChat(UserModel user) {
    // Here you can navigate to chat page
    print('Start chat with ${user.name}');
  }
}
