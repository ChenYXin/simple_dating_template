import 'package:flutter/material.dart';
import '../models/user_model.dart';
import 'sv_cache_image.dart';

/// Swipeable card widget
class SwipeableCard extends StatefulWidget {
  final UserModel user;
  final VoidCallback? onSwipeLeft;
  final VoidCallback? onSwipeRight;
  final VoidCallback? onSwipeUp;

  const SwipeableCard({
    super.key,
    required this.user,
    this.onSwipeLeft,
    this.onSwipeRight,
    this.onSwipeUp,
  });

  @override
  State<SwipeableCard> createState() => _SwipeableCardState();
}

class _SwipeableCardState extends State<SwipeableCard>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;

  Offset _dragOffset = Offset.zero;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 1,
      end: 0.8,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));
  }

  @override
  void didUpdateWidget(SwipeableCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset state when widget updates (new user)
    if (oldWidget.user.id != widget.user.id) {
      _forceReset();
    }
  }

  void _resetState() {
    _animationController.stop();
    _animationController.reset();
    setState(() {
      _dragOffset = Offset.zero;
      _isDragging = false;
    });
  }

  void _forceReset() {
    if (mounted) {
      _animationController.stop();
      _animationController.reset();
      setState(() {
        _dragOffset = Offset.zero;
        _isDragging = false;
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onPanStart(DragStartDetails details) {
    _animationController.stop();
    _isDragging = true;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (!_isDragging) return;

    setState(() {
      _dragOffset += details.delta;
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (!_isDragging) return;

    _isDragging = false;

    const double threshold = 100.0;
    final double velocity = details.velocity.pixelsPerSecond.dx;

    if (_dragOffset.dx.abs() > threshold || velocity.abs() > 500) {
      // Swipe detected
      if (_dragOffset.dx > 0 || velocity > 0) {
        // Swipe right - like
        _animateSwipe(const Offset(2, 0), 0.3, widget.onSwipeRight);
      } else {
        // Swipe left - pass
        _animateSwipe(const Offset(-2, 0), -0.3, widget.onSwipeLeft);
      }
    } else if (_dragOffset.dy < -threshold || details.velocity.pixelsPerSecond.dy < -500) {
      // Swipe up - super like
      _animateSwipe(const Offset(0, -2), 0, widget.onSwipeUp);
    } else {
      // Return to center
      _animateReturn();
    }
  }

  void _animateSwipe(Offset endOffset, double rotation, VoidCallback? callback) {
    final screenWidth = MediaQuery.of(context).size.width;

    _animationController.reset();

    _slideAnimation = Tween<Offset>(
      begin: _dragOffset / screenWidth,
      end: endOffset,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _rotationAnimation = Tween<double>(
      begin: _dragOffset.dx * 0.001,
      end: rotation,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _animationController.forward().then((_) {
      if (mounted) {
        setState(() {
          // 中文注释：动画结束后将内部拖拽偏移复原为0
          _dragOffset = Offset.zero;
        });
        // 中文注释：不要在这里 reset，否则 _slideAnimation.value 会回到 begin 造成“悬浮”
        callback?.call();
      }
    });
  }

  void _animateReturn() {
    final screenWidth = MediaQuery.of(context).size.width;

    _animationController.reset();

    _slideAnimation = Tween<Offset>(
      begin: _dragOffset / screenWidth,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _rotationAnimation = Tween<double>(
      begin: _dragOffset.dx * 0.001,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));

    _animationController.forward().then((_) {
      if (mounted) {
        setState(() {
          // 中文注释：动画结束后归零偏移
          _dragOffset = Offset.zero;
        });
        // 中文注释：不要 reset，避免 _slideAnimation.value 重新取 begin 导致定位错误
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return GestureDetector(
      onPanStart: _onPanStart,
      onPanUpdate: _onPanUpdate,
      onPanEnd: _onPanEnd,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          // Calculate current transform values
          Offset currentOffset;
          double currentRotation;

          if (_isDragging) {
            // During drag, use drag offset directly
            currentOffset = _dragOffset;
            currentRotation = _dragOffset.dx * 0.001;
          } else if (_animationController.isAnimating) {
            // 动画过程中使用动画值
            currentOffset = _slideAnimation.value * screenSize.width;
            currentRotation = _rotationAnimation.value;
          } else {
            // 非拖拽且非动画：强制回到原点
            currentOffset = Offset.zero;
            currentRotation = 0.0;
          }

          // 中文注释：非拖拽且非动画时，强制 scale 为 1，避免回弹后出现缩放未复原
          final scale = (_isDragging || !_animationController.isAnimating)
              ? 1.0
              : _scaleAnimation.value;

          return Transform.translate(
            offset: currentOffset,
            child: Transform.rotate(
              angle: currentRotation,
              child: Transform.scale(
                scale: scale,
                child: Container(
                  width: screenSize.width - 32,
                  height: screenSize.height * 0.7,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Stack(
                      children: [
                        // Background image
                        SvCacheImage(
                          imageUrl: widget.user.imageUrl,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        // Gradient overlay
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 150,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.8),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // User info
                        Positioned(
                          bottom: 20,
                          left: 20,
                          right: 20,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    widget.user.name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  if (widget.user.isOnline)
                                    Container(
                                      width: 12,
                                      height: 12,
                                      decoration: const BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  if (widget.user.isVerified) ...[
                                    const SizedBox(width: 8),
                                    const Icon(
                                      Icons.verified,
                                      color: Colors.blue,
                                      size: 20,
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${widget.user.age} years old',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                              ),
                              if (widget.user.bio != null) ...[
                                const SizedBox(height: 8),
                                Text(
                                  widget.user.bio!,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        // Swipe indicators
                        if (_isDragging) ...[
                          if (_dragOffset.dx > 50)
                            Positioned(
                              top: 50,
                              right: 20,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.8),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  'LIKE',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          if (_dragOffset.dx < -50)
                            Positioned(
                              top: 50,
                              left: 20,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.8),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  'PASS',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          if (_dragOffset.dy < -50)
                            Positioned(
                              top: 50,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'SUPER LIKE',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
