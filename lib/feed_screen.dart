// lib/feed_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'models.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  bool _notificationActive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            _notificationActive
                ? CupertinoIcons.bell_fill
                : CupertinoIcons.bell,
            color: _notificationActive ? Colors.amber : Colors.white,
          ),
          onPressed: () {
            setState(() {
              _notificationActive = !_notificationActive;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  _notificationActive
                      ? 'Notifications Enabled'
                      : 'Notifications Muted',
                ),
                duration: const Duration(seconds: 1),
                backgroundColor: const Color(0xFF161616),
              ),
            );
          },
        ),
        title: const Text(
          'Feed',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(
              CupertinoIcons.ellipsis_vertical,
              color: Colors.white,
            ),
            color: const Color(0xFF1A1A1A),
            onSelected: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Selected: $value'),
                  backgroundColor: const Color(0xFF111111),
                ),
              );
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(
                value: 'Refresh',
                child: Text(
                  'Refresh Feed',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const PopupMenuItem(
                value: 'Mute',
                child: Text(
                  'Mute All Stories',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildStories()),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return _PostItemWidget(
                key: ValueKey(AppData.posts[index].id),
                post: AppData.posts[index],
              );
            }, childCount: AppData.posts.length),
          ),
        ],
      ),
    );
  }

  Widget _buildStories() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: AppData.stories.length,
        itemBuilder: (context, index) {
          final story = AppData.stories[index];
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: story.hasNew ? Colors.white : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.grey,
                    backgroundImage: AssetImage(story.image),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  story.username.toUpperCase(),
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PostItemWidget extends StatefulWidget {
  final Post post;
  const _PostItemWidget({super.key, required this.post});

  @override
  State<_PostItemWidget> createState() => _PostItemWidgetState();
}

class _PostItemWidgetState extends State<_PostItemWidget> {
  int currentIndex = 0;

  // Bottom Sheet for Comments
  void _openCommentBox(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF161616),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Comments',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 16),
              const Expanded(
                child: Center(
                  child: Text(
                    'No comments yet. Be the first!',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
              TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Add a comment...',
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.black,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: const Icon(
                    CupertinoIcons.arrow_up_circle_fill,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. User Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey,
                  backgroundImage: AssetImage(post.avatarImage),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppData.loggedInName.isNotEmpty
                          ? AppData.loggedInName
                          : post.username.toUpperCase(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      AppData.loggedInHandle.isNotEmpty
                          ? AppData.loggedInHandle
                          : post.handle,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(CupertinoIcons.ellipsis, color: Colors.grey),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // 2. Upgraded Carousel Image Viewer & Overlays
          Stack(
            children: [
              CarouselSlider(
                options: CarouselOptions(
                  height: 400,
                  viewportFraction: 1.0,
                  enableInfiniteScroll: false,
                  onPageChanged: (index, _) =>
                      setState(() => currentIndex = index),
                ),
                // Uses dynamic model assets fallback to hardcoded img1 & img2 if empty
                items:
                    (post.images.isEmpty
                            ? ['assets/img1.png', 'assets/img2.png']
                            : post.images)
                        .map((img) {
                          return Builder(
                            builder: (BuildContext context) {
                              return GestureDetector(
                                onDoubleTap: () {
                                  setState(() {
                                    post.isLiked = !post.isLiked;
                                    if (post.isLiked) {
                                      post.likes++;
                                    } else {
                                      post.likes--;
                                    }
                                  });
                                },
                                child: Container(
                                  width: MediaQuery.of(context).size.width,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1A1A1A),
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(24),
                                    child: Image.asset(
                                      img,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return const Center(
                                              child: Icon(
                                                CupertinoIcons.photo,
                                                color: Colors.grey,
                                                size: 40,
                                              ),
                                            );
                                          },
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        })
                        .toList(),
              ),

              // View Items Overlay Pill
              Positioned(
                bottom: 16,
                left: 32,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(CupertinoIcons.bag, color: Colors.white, size: 16),
                      SizedBox(width: 8),
                      Text(
                        'View items in this look',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),

              // Bookmark Overlay
              Positioned(
                bottom: 12,
                right: 28,
                child: IconButton(
                  icon: Icon(
                    post.isBookmarked
                        ? CupertinoIcons.bookmark_fill
                        : CupertinoIcons.bookmark,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      post.isBookmarked = !post.isBookmarked;
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 3. Carousel Dot Indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              post.images.isEmpty ? 2 : post.images.length,
              (index) => Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: currentIndex == index ? Colors.white : Colors.white38,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // 4. Action Dock (Like, Comment, Share)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    post.isLiked
                        ? CupertinoIcons.heart_fill
                        : CupertinoIcons.heart,
                    color: post.isLiked ? Colors.redAccent : Colors.white,
                    size: 28,
                  ),
                  onPressed: () {
                    setState(() {
                      post.isLiked = !post.isLiked;
                      if (post.isLiked) {
                        post.likes++;
                      } else {
                        post.likes--;
                      }
                    });
                  },
                ),
                const SizedBox(width: 16),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(
                    CupertinoIcons.chat_bubble,
                    color: Colors.white,
                    size: 28,
                  ),
                  onPressed: () => _openCommentBox(context),
                ),
                const SizedBox(width: 16),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(
                    CupertinoIcons.paperplane,
                    color: Colors.white,
                    size: 28,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Share menu opened'),
                        backgroundColor: Color(0xFF111111),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          // 5. Total Likes
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              '${post.likes} likes',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
