import 'package:flutter/material.dart';
import '../models/user_model.dart';

/// Discover page view model
class DiscoverViewModel extends ChangeNotifier {
  List<UserModel> _users = [];
  int _currentIndex = 0;
  bool _isLoading = false;

  List<UserModel> get users => _users;
  int get currentIndex => _currentIndex;
  bool get isLoading => _isLoading;
  UserModel? get currentUser => _currentIndex < _users.length ? _users[_currentIndex] : null;

  /// Initialize data
  void initData() {
    _isLoading = true;
    notifyListeners();

    // Mock data with reliable image URLs
    _users = [
      UserModel(
        id: '1',
        name: 'Rohini',
        age: 25,
        imageUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=400&h=600&fit=crop&crop=face',
        bio: 'Love traveling and photography',
        isOnline: true,
      ),
      UserModel(
        id: '2',
        name: 'Juli',
        age: 23,
        imageUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400&h=600&fit=crop&crop=face',
        bio: 'Passionate about music and art',
        isVerified: true,
      ),
      UserModel(
        id: '3',
        name: 'Roma',
        age: 27,
        imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400&h=600&fit=crop&crop=face',
        bio: 'Fitness enthusiast',
        isOnline: true,
      ),
      UserModel(
        id: '4',
        name: 'Emma',
        age: 24,
        imageUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&h=600&fit=crop&crop=face',
        bio: 'Coffee lover and bookworm',
        isOnline: false,
      ),
      UserModel(
        id: '5',
        name: 'Sophia',
        age: 26,
        imageUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400&h=600&fit=crop&crop=face',
        bio: 'Adventure seeker',
        isVerified: true,
        isOnline: true,
      ),
      UserModel(
        id: '6',
        name: 'Olivia',
        age: 22,
        imageUrl: 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400&h=600&fit=crop&crop=face',
        bio: 'Nature lover and hiker',
        isOnline: true,
      ),
      UserModel(
        id: '7',
        name: 'Ava',
        age: 25,
        imageUrl: 'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=400&h=600&fit=crop&crop=face',
        bio: 'Artist and creative soul',
        isVerified: true,
        isOnline: false,
      ),
      UserModel(
        id: '8',
        name: 'Isabella',
        age: 23,
        imageUrl: 'https://images.unsplash.com/photo-1506863530036-1efeddceb993?w=400&h=600&fit=crop&crop=face',
        bio: 'Yoga instructor and wellness coach',
        isOnline: true,
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  /// Like current user
  void likeUser() {
    if (_currentIndex < _users.length) {
      _nextUser();
    }
  }

  /// Pass current user
  void passUser() {
    if (_currentIndex < _users.length) {
      _nextUser();
    }
  }

  /// Super like current user
  void superLikeUser() {
    if (_currentIndex < _users.length) {
      _nextUser();
    }
  }

  /// Switch to next user
  void _nextUser() {
    if (_currentIndex < _users.length - 1) {
      _currentIndex++;
      notifyListeners();
    } else {
      // Reload more users
      _loadMoreUsers();
    }
  }

  /// Load more users
  void _loadMoreUsers() {
    // Here you can call API to load more users
    // For now, we'll add more mock users
    final newUsers = [
      UserModel(
        id: '${_users.length + 1}',
        name: 'Mia',
        age: 24,
        imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=400&h=600&fit=crop&crop=face',
        bio: 'Dancer and choreographer',
        isOnline: true,
      ),
      UserModel(
        id: '${_users.length + 2}',
        name: 'Charlotte',
        age: 26,
        imageUrl: 'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=400&h=600&fit=crop&crop=face',
        bio: 'Chef and food enthusiast',
        isVerified: true,
        isOnline: false,
      ),
      UserModel(
        id: '${_users.length + 3}',
        name: 'Amelia',
        age: 23,
        imageUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&h=600&fit=crop&crop=face',
        bio: 'Writer and storyteller',
        isOnline: true,
      ),
    ];

    _users.addAll(newUsers);
    _currentIndex++;
    notifyListeners();
  }
}
