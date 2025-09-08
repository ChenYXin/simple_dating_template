import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/discover_viewmodel.dart';
import '../widgets/swipeable_card.dart';
import '../widgets/sv_cache_image.dart';

/// Discover page
class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DiscoverViewModel>().initData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Discover',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: Consumer<DiscoverViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.currentUser == null) {
            return const Center(
              child: Text(
                'No more users',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Swipeable card stack
                Expanded(
                  child: Stack(
                    children: [
                      // Background cards for depth effect
                      if (viewModel.users.length > viewModel.currentIndex + 2)
                        Positioned(
                          top: 20,
                          left: 10,
                          right: 10,
                          bottom: 0,
                          child: Transform.scale(
                            scale: 0.9,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 5,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      if (viewModel.users.length > viewModel.currentIndex + 1)
                        Positioned(
                          top: 10,
                          left: 5,
                          right: 5,
                          bottom: 0,
                          child: Transform.scale(
                            scale: 0.95,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: viewModel.users.length > viewModel.currentIndex + 1
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: SvCacheImage(
                                        imageUrl: viewModel.users[viewModel.currentIndex + 1].imageUrl,
                                        width: double.infinity,
                                        height: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      // Current card
                      Positioned.fill(
                        child: SwipeableCard(
                          key: ValueKey(viewModel.currentUser!.id),
                          user: viewModel.currentUser!,
                          onSwipeLeft: viewModel.passUser,
                          onSwipeRight: viewModel.likeUser,
                          onSwipeUp: viewModel.superLikeUser,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // Action buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Pass button
                    _buildActionButton(
                      icon: Icons.close,
                      color: Colors.grey,
                      onTap: viewModel.passUser,
                    ),
                    // Reload button
                    _buildActionButton(
                      icon: Icons.refresh,
                      color: Colors.blue,
                      onTap: viewModel.initData,
                      size: 45,
                    ),
                    // Super like button
                    _buildActionButton(
                      icon: Icons.star,
                      color: Colors.blue,
                      onTap: viewModel.superLikeUser,
                    ),
                    // Like button
                    _buildActionButton(
                      icon: Icons.favorite,
                      color: Colors.pink,
                      onTap: viewModel.likeUser,
                      size: 55,
                    ),
                    // Message button
                    _buildActionButton(
                      icon: Icons.chat_bubble,
                      color: Colors.purple,
                      onTap: () {
                        // Navigate to chat page
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    double size = 50,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: color,
          size: size * 0.5,
        ),
      ),
    );
  }
}
