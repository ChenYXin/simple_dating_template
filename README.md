# 💘 Simple Dating App

一个使用 Flutter 构建的轻量交友模板应用。内置卡片滑动、匹配列表、个人资料等基础模块，遵循 MVVM 架构，使用 Provider 管理状态，统一路由（NavigatorUtils）与图片缓存（SvCacheImage），支持中英文国际化，适合二次开发与学习示例。🎯

---

## 🎥 Demo | 截图 & GIF

<p align="center">
  <img src="screenshot/simple_dating_template.gif" alt="Simple Dating App Demo" height="420"/>
</p>

<p align="center">
  <img src="screenshot/screenshot_1.png" alt="Discover" width="30%"/>
  <img src="screenshot/screenshot_2.png" alt="Matches"  width="30%"/>
  <img src="screenshot/screenshot_3.png" alt="Profile"  width="30%"/>
</p>

> 小贴士：若图片在 GitHub 不显示，请确认 screenshot 目录已随仓库推送。

---

## ✨ 亮点功能

- 🃏 卡片滑动：支持左滑 PASS、右滑 LIKE、上滑 SUPER LIKE，带回弹与离场动画
- ⚙️ 架构清晰：MVVM + Provider，视图与业务解耦，易于扩展和测试
- 🧭 统一导航：所有路由通过 NavigatorUtils 管理
- 🖼️ 图片体验：SvCacheImage 统一图片缓存与加载占位
- 🌍 国际化：内置中/英双语（l10n），文案集中管理
- 🧩 可复用组件：SwipeableCard、底部导航、卡片堆叠等

---

## 🧱 技术栈

- Flutter 3.x
- 状态管理：Provider
- 架构模式：MVVM（View / ViewModel / Model）
- 路由：NavigatorUtils（项目内封装）
- 国际化：Flutter 官方 l10n
- 图片：自定义 SvCacheImage 组件

---

## 🗂️ 目录结构

```
lib/
├── main.dart                 # 应用入口
├── models/                   # 数据模型
│   └── user_model.dart
├── viewmodels/               # 视图模型（MVVM）
│   ├── discover_viewmodel.dart
│   ├── matches_viewmodel.dart
│   └── profile_viewmodel.dart
├── views/                    # 页面视图
│   ├── discover_page.dart
│   ├── matches_page.dart
│   ├── profile_page.dart
│   └── main_page.dart
├── widgets/                  # 通用组件
│   ├── sv_cache_image.dart
│   └── swipeable_card.dart
├── utils/                    # 工具类
│   └── navigator_utils.dart
└── l10n/                     # 国际化
    └── app_localizations.dart
```

---

## 🚀 快速开始（Getting Started）

### 环境要求
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0
- Android Studio / Xcode / VS Code（任选其一）

### 安装与运行
```bash
# 1) 克隆仓库
git clone https://github.com/yourname/simple_dating_app.git
cd simple_dating_app

# 2) 拉取依赖
flutter pub get

# 3) 运行（连接真机或打开模拟器）
flutter run
```

### 测试
```bash
flutter test
```

### 打包（示例）
```bash
# Android APK（调试/发布）
flutter build apk --debug
flutter build apk --release

# iOS（需 macOS + Xcode）
flutter build ios --release
```

---

## 🌐 国际化（i18n）
- 支持中文与英文；所有用户可见文本均需从 l10n 文案读取
- 文案与生成文件位于 `lib/l10n/`
- 如需新增语言：在 ARB 中添加文案，执行 `flutter gen-l10n`

---

## 🧭 路由与图片规范
- 路由跳转：统一使用 `NavigatorUtils`，集中收口，便于维护与埋点
- 图片展示：统一使用 `SvCacheImage`，具备缓存与占位能力

---

## 📏 开发规范
- 架构：MVVM；页面通过 Provider 订阅 ViewModel
- 状态：使用 Provider 替代 setState（除极少数纯 UI 动画场景）
- 注释：代码注释使用中文
- 文本：所有用户可见文本需国际化（中/英）

---

## 🤝 贡献与支持
- 欢迎 Issue / PR！
- 提交规范建议：`feat:` / `fix:` / `docs:` / `refactor:` / `test:` / `chore:`
- 如果这个项目对你有帮助，别忘了点个 Star ⭐ 支持一下！

---

## 📄 许可证
本项目基于 MIT License 开源，详见 [LICENSE](LICENSE)。
