import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/supabase_service.dart';
import '../../services/user_profile_service.dart';
import '../../l10n/app_localizations.dart';
import '../../config/app_colors.dart';

class MatchingScreen extends StatefulWidget {
  const MatchingScreen({super.key});

  @override
  State<MatchingScreen> createState() => _MatchingScreenState();
}

class _MatchingScreenState extends State<MatchingScreen> {
  List<Map<String, dynamic>> _potentialMatches = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMatches();
  }

  Future<void> _loadMatches() async {
    setState(() => _isLoading = true);
    final matches = await SupabaseService.getPotentialMatches();
    if (mounted) {
      setState(() {
        _potentialMatches = matches;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final profileService = Provider.of<UserProfileService>(context);
    final hasProfile = profileService.currentProfile?.hasCompleteProfile ?? false;

    if (!hasProfile) {
      return Scaffold(
        appBar: AppBar(title: const Text('매칭 찾기')), // Localization needed
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('프로필을 먼저 완성해주세요.'), // Localization needed
              ElevatedButton(
                onPressed: () {
                  // Navigate to profile edit
                },
                child: const Text('프로필 설정'), // Localization needed
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('운명의 상대 찾기'), // Localization needed
        backgroundColor: AppColors.surface,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _potentialMatches.isEmpty
              ? const Center(child: Text('추천할 상대를 찾지 못했습니다.')) // Localization needed
              : ListView.builder(
                  itemCount: _potentialMatches.length,
                  itemBuilder: (context, index) {
                    final match = _potentialMatches[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      color: AppColors.surface,
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: AppColors.primary,
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        title: Text(
                          match['name'] ?? 'Unknown',
                          style: const TextStyle(color: AppColors.textPrimary),
                        ),
                        subtitle: Text(
                          '${match['birth_date']?.substring(0, 4) ?? ''}년생',
                          style: const TextStyle(color: AppColors.textSecondary),
                        ),
                        trailing: ElevatedButton(
                          onPressed: () {
                            // Request match logic
                            SupabaseService.requestMatch(match['id']);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('매칭 요청을 보냈습니다!')), // Localization needed
                            );
                          },
                          child: const Text('매칭 요청'), // Localization needed
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
