class SupabaseConfig {
  static const String url = 'https://sebnyfnlkwftqpxnjibp.supabase.co';
  static const String anonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InNlYm55Zm5sa3dmdHFweG5qaWJwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjYxMjc0MDIsImV4cCI6MjA4MTcwMzQwMn0.ROpyuuf5udvpjuSvA5PRajIWy-Xq6Fg2OXjWgRYFQf4';
  
  // 테이블 이름
  static const String reportsTable = 'fortella_customer_report';
  static const String profilesTable = 'profiles';
  static const String matchesTable = 'matches';
  static const String messagesTable = 'messages';
  
  // 보안상 민감한 정보이므로 실제 배포 시에는 
  // 환경 변수나 별도 설정 파일로 관리하는 것을 권장합니다.
}