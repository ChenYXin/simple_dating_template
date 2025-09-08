import 'package:flutter/material.dart';

/// 应用国际化
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en', 'US'), // 英语
    Locale('zh', 'CN'), // 中文
  ];

  // 通用文本
  String get appName => _localizedValues[locale.languageCode]!['app_name']!;
  String get discover => _localizedValues[locale.languageCode]!['discover']!;
  String get matches => _localizedValues[locale.languageCode]!['matches']!;
  String get profile => _localizedValues[locale.languageCode]!['profile']!;
  String get newMatches => _localizedValues[locale.languageCode]!['new_matches']!;
  String get messages => _localizedValues[locale.languageCode]!['messages']!;
  String get about => _localizedValues[locale.languageCode]!['about']!;
  String get age => _localizedValues[locale.languageCode]!['age']!;
  String get location => _localizedValues[locale.languageCode]!['location']!;
  String get email => _localizedValues[locale.languageCode]!['email']!;
  String get editProfile => _localizedValues[locale.languageCode]!['edit_profile']!;
  String get settings => _localizedValues[locale.languageCode]!['settings']!;
  String get logout => _localizedValues[locale.languageCode]!['logout']!;
  String get online => _localizedValues[locale.languageCode]!['online']!;
  String get offline => _localizedValues[locale.languageCode]!['offline']!;
  String get yearsOld => _localizedValues[locale.languageCode]!['years_old']!;
  String get noMoreUsers => _localizedValues[locale.languageCode]!['no_more_users']!;
  String get loadFailed => _localizedValues[locale.languageCode]!['load_failed']!;
  String get recentlyActive => _localizedValues[locale.languageCode]!['recently_active']!;
  String get hourAgo => _localizedValues[locale.languageCode]!['hour_ago']!;

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_name': 'Simple Dating App',
      'discover': 'Discover',
      'matches': 'Matches',
      'profile': 'Profile',
      'new_matches': 'New Matches',
      'messages': 'Messages',
      'about': 'About',
      'age': 'Age',
      'location': 'Location',
      'email': 'Email',
      'edit_profile': 'Edit Profile',
      'settings': 'Settings',
      'logout': 'Logout',
      'online': 'Online',
      'offline': 'Offline',
      'years_old': 'years old',
      'no_more_users': 'No more users',
      'load_failed': 'Load failed',
      'recently_active': 'Recently active',
      'hour_ago': '1 hour ago',
    },
    'zh': {
      'app_name': '简单交友应用',
      'discover': '发现',
      'matches': '匹配',
      'profile': '个人资料',
      'new_matches': '新匹配',
      'messages': '消息',
      'about': '关于',
      'age': '年龄',
      'location': '位置',
      'email': '邮箱',
      'edit_profile': '编辑个人资料',
      'settings': '设置',
      'logout': '退出登录',
      'online': '在线',
      'offline': '离线',
      'years_old': '岁',
      'no_more_users': '没有更多用户了',
      'load_failed': '加载失败',
      'recently_active': '最近活跃时间',
      'hour_ago': '1小时前',
    },
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales
        .any((supportedLocale) => supportedLocale.languageCode == locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
