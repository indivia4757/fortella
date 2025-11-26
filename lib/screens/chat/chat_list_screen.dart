import 'package:flutter/material.dart';
import '../../services/supabase_service.dart';
import '../../config/app_colors.dart';
import 'chat_screen.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  List<Map<String, dynamic>> _matches = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMatches();
  }

  Future<void> _loadMatches() async {
    setState(() => _isLoading = true);
    final matches = await SupabaseService.getMyMatches();
    if (mounted) {
      setState(() {
        _matches = matches;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('채팅 목록'), // Localization needed
        backgroundColor: AppColors.surface,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _matches.isEmpty
              ? const Center(child: Text('진행 중인 채팅이 없습니다.')) // Localization needed
              : ListView.builder(
                  itemCount: _matches.length,
                  itemBuilder: (context, index) {
                    final match = _matches[index];
                    final myId = SupabaseService.currentUserId;
                    final otherUser = match['user_id_1']['id'] == myId
                        ? match['user_id_2']
                        : match['user_id_1'];

                    return ListTile(
                      title: Text(
                        otherUser['name'] ?? 'Unknown',
                        style: const TextStyle(color: AppColors.textPrimary),
                      ),
                      subtitle: const Text(
                        '대화를 시작해보세요!',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatScreen(
                              matchId: match['id'],
                              otherUserName: otherUser['name'] ?? 'Unknown',
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}
