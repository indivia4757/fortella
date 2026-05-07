import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

enum AuthStatus { unknown, anonymous, authenticated }

class AuthService extends ChangeNotifier {
  final SupabaseClient _client = Supabase.instance.client;

  AuthStatus _status = AuthStatus.unknown;
  User? _user;

  AuthStatus get status => _status;
  User? get user => _user;
  bool get isAuthenticated => _status == AuthStatus.authenticated;
  bool get isAnonymous => _status == AuthStatus.anonymous;
  String? get userId => _user?.id;
  String? get userEmail => _user?.email;

  /// 로그인 제공자 이름 (apple, google, anonymous)
  String get providerName {
    if (_user == null) return 'anonymous';
    final identities = _user!.identities;
    if (identities != null && identities.isNotEmpty) {
      return identities.first.provider;
    }
    if (_user!.isAnonymous) return 'anonymous';
    return 'unknown';
  }

  /// 초기화: 기존 세션 확인 + auth 상태 리스닝
  Future<void> initialize() async {
    // auth 상태 변경 리스닝
    _client.auth.onAuthStateChange.listen((data) {
      _user = data.session?.user;
      _updateStatus();
    });

    // 기존 세션 확인
    final session = _client.auth.currentSession;
    if (session != null) {
      _user = session.user;
      _updateStatus();
    }
    // 세션 없으면 status는 unknown 유지 (LoginScreen 표시)
  }

  /// 세션 존재 여부 (첫 실행 vs 기존 사용자 판별)
  bool get hasSession => _client.auth.currentSession != null;

  void _updateStatus() {
    if (_user == null) {
      _status = AuthStatus.unknown;
    } else if (_user!.isAnonymous) {
      _status = AuthStatus.anonymous;
    } else {
      _status = AuthStatus.authenticated;
    }
    notifyListeners();
  }

  /// 익명 로그인 (최대 3회 재시도)
  Future<bool> signInAnonymously() async {
    for (int attempt = 0; attempt < 3; attempt++) {
      try {
        final response = await _client.auth.signInAnonymously();
        _user = response.user;
        _updateStatus();
        debugPrint('AuthService: Anonymous sign-in succeeded');
        return true;
      } catch (e) {
        debugPrint('AuthService: Anonymous sign-in attempt ${attempt + 1} failed: $e');
        if (attempt < 2) {
          await Future.delayed(Duration(seconds: (attempt + 1) * 2));
        }
      }
    }
    debugPrint('AuthService: All anonymous sign-in attempts failed');
    return false;
  }

  /// Apple 로그인 (네이티브)
  Future<bool> signInWithApple() async {
    try {
      // nonce 생성 (보안)
      final rawNonce = _generateNonce();
      final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();

      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: hashedNonce,
      );

      final idToken = credential.identityToken;
      if (idToken == null) {
        debugPrint('AuthService: Apple ID token is null');
        return false;
      }

      final response = await _client.auth.signInWithIdToken(
        provider: OAuthProvider.apple,
        idToken: idToken,
        nonce: rawNonce,
      );

      _user = response.user;
      _updateStatus();
      debugPrint('AuthService: Apple sign-in succeeded');
      return true;
    } catch (e) {
      debugPrint('AuthService: Apple sign-in failed: $e');
      return false;
    }
  }

  String _generateNonce([int length = 32]) {
    const charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)]).join();
  }

  /// Google 로그인
  Future<bool> signInWithGoogle() async {
    try {
      // Google Sign In
      // TODO: Google Cloud Console에서 OAuth 2.0 Web Client ID를 발급받아 아래에 입력하세요.
      // https://console.cloud.google.com/ → API 및 서비스 → 사용자 인증 정보
      // 설정하지 않으면 Android에서 Google 로그인이 실패할 수 있습니다.
      const webClientId = '';
      if (webClientId.isEmpty) {
        debugPrint('AuthService: Google Web Client ID가 설정되지 않았습니다. Google 로그인이 제한될 수 있습니다.');
      }
      final googleSignIn = GoogleSignIn(
        serverClientId: webClientId.isEmpty ? null : webClientId,
      );
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        debugPrint('AuthService: Google sign-in cancelled');
        return false;
      }

      final googleAuth = await googleUser.authentication;
      final idToken = googleAuth.idToken;
      final accessToken = googleAuth.accessToken;

      if (idToken == null) {
        debugPrint('AuthService: Google ID token is null');
        return false;
      }

      final response = await _client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );

      _user = response.user;
      _updateStatus();
      debugPrint('AuthService: Google sign-in succeeded');
      return true;
    } catch (e) {
      debugPrint('AuthService: Google sign-in failed: $e');
      return false;
    }
  }

  /// 로그아웃 → 익명 세션으로 전환
  Future<void> signOut() async {
    try {
      await _client.auth.signOut();
      // 익명으로 다시 로그인
      await signInAnonymously();
    } catch (e) {
      debugPrint('AuthService: Sign out failed: $e');
    }
  }

  /// 계정 삭제 (App Store 정책 준수)
  Future<bool> deleteAccount() async {
    try {
      // Supabase에서 사용자 삭제를 위해 Edge Function 호출
      // (클라이언트에서 직접 삭제는 admin 권한 필요)
      final userId = _user?.id;
      if (userId == null) return false;

      await _client.functions.invoke(
        'delete-user',
        body: {'user_id': userId},
      );

      await _client.auth.signOut();
      // 익명으로 재로그인
      await signInAnonymously();
      debugPrint('AuthService: Account deleted successfully');
      return true;
    } catch (e) {
      debugPrint('AuthService: Account deletion failed: $e');
      // 폴백: 로그아웃만 수행
      await signOut();
      return false;
    }
  }
}
