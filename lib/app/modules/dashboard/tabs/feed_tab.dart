import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../dashboard_controller.dart';

class FeedTab extends StatelessWidget {
  const FeedTab({super.key});

  IconData _getAvatarIcon(String author) {
    switch (author) {
      case 'Sports Department':
        return Icons.run_circle_outlined;
      case 'Music & Arts Club':
        return Icons.music_note;
      case 'Science Club':
        return Icons.science;
      default:
        return Icons.person;
    }
  }

  IconData _getBannerIcon(String author) {
    switch (author) {
      case 'Sports Department':
        return Icons.emoji_events;
      case 'Music & Arts Club':
        return Icons.music_video;
      case 'Science Club':
        return Icons.biotech;
      default:
        return Icons.star;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DashboardController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      final posts = controller.feedPosts;

      if (posts.isEmpty) {
        return const Center(child: Text("No posts in the feed yet."));
      }

      return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          final String author = post['author'] as String;
          final String time = post['time'] as String;
          final int avatarColorVal = post['avatarColor'] as int;
          final int avatarIconColorVal = post['avatarIconColor'] as int;
          final String text = post['text'] as String;
          
          final int? bannerColorVal = post['bannerColor'] as int?;
          final int? bannerIconColorVal = post['bannerIconColor'] as int?;

          final int likes = post['likes'] as int;
          final int comments = post['comments'] as int;
          final bool isLiked = post['isLiked'] as bool;

          final avatarColor = Color(avatarColorVal);
          final avatarIconColor = Color(avatarIconColorVal);
          final avatarIcon = _getAvatarIcon(author);

          return Card(
            margin: const EdgeInsets.only(bottom: 20),
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header (Author, Time, Avatar)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: avatarColor,
                        child: Icon(avatarIcon, color: avatarIconColor, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              author,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              time,
                              style: const TextStyle(color: Colors.grey, fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.more_horiz, color: Colors.grey, size: 20),
                        onPressed: () => _showPostActions(context, author),
                      ),
                    ],
                  ),
                ),

                // Post Text Content
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 12.0),
                  child: Text(
                    text,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ),

                // Post Banner/Media Card (if available)
                if (bannerColorVal != null && bannerIconColorVal != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 12.0),
                    child: Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isDark
                              ? [
                                  const Color(0xFF1E293B),
                                  const Color(0xFF0F172A),
                                ]
                              : [
                                  Color(bannerColorVal),
                                  Color(bannerColorVal).withValues(alpha: 0.6),
                                ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          // Background design elements (circles)
                          Positioned(
                            right: -20,
                            bottom: -20,
                            child: CircleAvatar(
                              radius: 80,
                              backgroundColor: Color(bannerIconColorVal).withValues(alpha: 0.1),
                            ),
                          ),
                          Positioned(
                            left: -40,
                            top: -40,
                            child: CircleAvatar(
                              radius: 60,
                              backgroundColor: isDark
                                  ? Colors.white.withValues(alpha: 0.03)
                                  : Colors.white.withValues(alpha: 0.1),
                            ),
                          ),
                          // Centered/Right Large Graphic Icon representing the event
                          Positioned(
                            right: 20,
                            bottom: 10,
                            top: 10,
                            child: Opacity(
                              opacity: isDark ? 0.15 : 0.25,
                              child: Icon(
                                _getBannerIcon(author),
                                size: 120,
                                color: Color(bannerIconColorVal),
                              ),
                            ),
                          ),
                          // Event Header Text Overlay
                          Positioned(
                            left: 16,
                            bottom: 16,
                            right: 140,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white24,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'EVENT HIGHLIGHT',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  author.toUpperCase(),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.5,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black26,
                                        blurRadius: 4,
                                        offset: Offset(1, 1),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Top-right Icon Badge
                          Positioned(
                            top: 16,
                            right: 16,
                            child: CircleAvatar(
                              backgroundColor: isDark ? const Color(0xFF0F172A) : Colors.white,
                              radius: 18,
                              child: Icon(
                                _getBannerIcon(author),
                                color: Color(bannerIconColorVal),
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                Divider(height: 1, color: isDark ? Colors.white12 : Colors.black12),

                // Bottom Action Buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  child: Row(
                    children: [
                      // Like Action
                      _buildActionButton(
                        icon: isLiked ? Icons.favorite : Icons.favorite_border,
                        iconColor: isLiked ? Colors.red : Colors.grey,
                        label: '$likes',
                        onTap: () => controller.togglePostLike(index),
                      ),
                      const SizedBox(width: 8),

                      // Comment Action
                      _buildActionButton(
                        icon: Icons.chat_bubble_outline,
                        iconColor: Colors.grey,
                        label: '$comments',
                        onTap: () => _showCommentsDialog(context, author),
                      ),
                      const Spacer(),

                      // Share Action
                      IconButton(
                        icon: const Icon(Icons.share_outlined, color: Colors.grey, size: 20),
                        onPressed: () => _sharePost(author),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    });
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color iconColor,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPostActions(BuildContext context, String author) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF0F172A) : Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.notifications_off_outlined),
              title: Text('Mute notifications from $author'),
              onTap: () => Get.back(),
            ),
            ListTile(
              leading: const Icon(Icons.report_gmailerrorred_outlined, color: Colors.red),
              title: const Text('Report Post', style: TextStyle(color: Colors.red)),
              onTap: () => Get.back(),
            ),
          ],
        ),
      ),
    );
  }

  void _showCommentsDialog(BuildContext context, String author) {
    final textController = TextEditingController();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          width: 340,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0F172A) : Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Comments on $author\'s Post',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 12),
              // Dummy comment 1
              _buildCommentItem('Meera Krishnan', 'So proud of our school team! Amazing work!', '2h ago'),
              const Divider(height: 16),
              // Dummy comment 2
              _buildCommentItem('Rajesh Kumar', 'Hearty congratulations to the boys!', '4h ago'),
              const SizedBox(height: 16),
              TextField(
                controller: textController,
                decoration: InputDecoration(
                  hintText: 'Add a comment...',
                  hintStyle: const TextStyle(fontSize: 13),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.send, color: isDark ? const Color(0xFF60A5FA) : const Color(0xFF1E3A8A), size: 18),
                    onPressed: () {
                      if (textController.text.trim().isNotEmpty) {
                        Get.back();
                        Get.snackbar(
                          'Success',
                          'Comment added successfully!',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      }
                    },
                  ),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCommentItem(String user, String comment, String time) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(user, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
            Text(time, style: const TextStyle(color: Colors.grey, fontSize: 10)),
          ],
        ),
        const SizedBox(height: 4),
        Text(comment, style: const TextStyle(fontSize: 12, height: 1.3)),
      ],
    );
  }

  void _sharePost(String author) {
    Get.snackbar(
      'Share Post',
      'Link to $author\'s post copied to clipboard.',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}
