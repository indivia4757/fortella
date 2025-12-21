#!/usr/bin/env python3
"""
Supabase 테스트 사용자 데이터 생성 스크립트
다양한 성별, 나이, 사주를 가진 100명의 테스트 사용자 생성
"""

import urllib.request
import urllib.error
import json
import random
from datetime import datetime, timedelta
import uuid
import ssl

# SSL 인증서 검증 비활성화 (테스트용)
ssl_context = ssl.create_default_context()
ssl_context.check_hostname = False
ssl_context.verify_mode = ssl.CERT_NONE

# Supabase 설정
SUPABASE_URL = "https://sebnyfnlkwftqpxnjibp.supabase.co"
SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InNlYm55Zm5sa3dmdHFweG5qaWJwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjYxMjc0MDIsImV4cCI6MjA4MTcwMzQwMn0.ROpyuuf5udvpjuSvA5PRajIWy-Xq6Fg2OXjWgRYFQf4"
PROFILES_TABLE = "profiles"

# 한국 이름 데이터
MALE_FIRST_NAMES = [
    "민준", "서준", "도윤", "예준", "시우", "하준", "주원", "지호", "지후", "준서",
    "준우", "현우", "도현", "지훈", "건우", "우진", "선우", "서진", "민재", "현준",
    "연우", "유준", "정우", "승현", "승우", "시윤", "준혁", "은우", "지원", "민성"
]

FEMALE_FIRST_NAMES = [
    "서윤", "서연", "지우", "서현", "민서", "하은", "하윤", "윤서", "지유", "채원",
    "수아", "지아", "지윤", "다은", "은서", "예은", "수빈", "소율", "예린", "아린",
    "예서", "소은", "시은", "채은", "지민", "서영", "유나", "나윤", "수민", "채린"
]

LAST_NAMES = [
    "김", "이", "박", "최", "정", "강", "조", "윤", "장", "임",
    "한", "오", "서", "신", "권", "황", "안", "송", "류", "홍"
]

COUNTRIES = ["대한민국", "대한민국", "대한민국", "미국", "일본", "중국"]

def generate_birth_date():
    """1980년~2002년 사이의 랜덤 생년월일 생성"""
    start_date = datetime(1980, 1, 1)
    end_date = datetime(2002, 12, 31)
    delta = end_date - start_date
    random_days = random.randint(0, delta.days)
    return start_date + timedelta(days=random_days)

def generate_birth_time():
    """랜덤 출생시간 생성 (0시~23시)"""
    hour = random.randint(0, 23)
    minute = random.randint(0, 59)
    return f"{hour}시 {minute}분"

def calculate_saju(birth_date, birth_hour):
    """간단한 사주 계산"""
    heavenly_stems = ['갑', '을', '병', '정', '무', '기', '경', '신', '임', '계']
    earthly_branches = ['자', '축', '인', '묘', '진', '사', '오', '미', '신', '유', '술', '해']

    year = birth_date.year
    month = birth_date.month
    day = birth_date.day

    year_stem = heavenly_stems[(year - 4) % 10]
    year_branch = earthly_branches[(year - 4) % 12]

    month_stem = heavenly_stems[(year * 12 + month - 1) % 10]
    month_branch = earthly_branches[(month - 1) % 12]

    day_stem = heavenly_stems[(year * 365 + month * 30 + day) % 10]
    day_branch = earthly_branches[(day - 1) % 12]

    hour_stem = heavenly_stems[birth_hour % 10]
    hour_branch = earthly_branches[((birth_hour + 1) // 2) % 12]

    return {
        "year": f"{year_stem}{year_branch}",
        "month": f"{month_stem}{month_branch}",
        "day": f"{day_stem}{day_branch}",
        "hour": f"{hour_stem}{hour_branch}"
    }

def generate_test_user(index):
    """테스트 사용자 한 명 생성"""
    # 성별 균등 분배
    gender = "남성" if index % 2 == 0 else "여성"

    # 이름 생성
    last_name = random.choice(LAST_NAMES)
    if gender == "남성":
        first_name = random.choice(MALE_FIRST_NAMES)
    else:
        first_name = random.choice(FEMALE_FIRST_NAMES)
    name = f"{last_name}{first_name}"

    # 생년월일/시간
    birth_date = generate_birth_date()
    birth_time = generate_birth_time()
    birth_hour = int(birth_time.split("시")[0])

    # 사주 계산
    saju = calculate_saju(birth_date, birth_hour)

    # 국가
    country = random.choice(COUNTRIES)

    return {
        "id": str(uuid.uuid4()),
        "name": name,
        "gender": gender,
        "birth_date": birth_date.strftime("%Y-%m-%d"),
        "birth_time": birth_time,
        "country": country,
        "saju_data": saju,
        "updated_at": datetime.now().isoformat()
    }

def insert_users_to_supabase(users):
    """Supabase에 사용자 데이터 삽입"""
    url = f"{SUPABASE_URL}/rest/v1/{PROFILES_TABLE}"

    headers = {
        "apikey": SUPABASE_ANON_KEY,
        "Authorization": f"Bearer {SUPABASE_ANON_KEY}",
        "Content-Type": "application/json",
        "Prefer": "return=minimal"
    }

    total_inserted = 0

    # 개별 삽입 (더 안정적)
    for i, user in enumerate(users):
        # saju_data를 JSON 문자열로 변환
        user_copy = user.copy()
        user_copy["saju_data"] = json.dumps(user["saju_data"])

        data = json.dumps(user_copy).encode('utf-8')

        req = urllib.request.Request(url, data=data, headers=headers, method='POST')

        try:
            with urllib.request.urlopen(req, context=ssl_context, timeout=30) as response:
                total_inserted += 1
                if (i + 1) % 10 == 0:
                    print(f"삽입 진행: {i + 1}/{len(users)}")
        except urllib.error.HTTPError as e:
            error_body = e.read().decode('utf-8')
            print(f"오류 ({user['name']}): {e.code} - {error_body}")
        except urllib.error.URLError as e:
            print(f"연결 오류 ({user['name']}): {e.reason}")
        except Exception as e:
            print(f"예외 ({user['name']}): {e}")

    return total_inserted

def main():
    print("=" * 50)
    print("Supabase 테스트 사용자 데이터 생성")
    print("=" * 50)

    # 100명의 테스트 사용자 생성
    print("\n100명의 테스트 사용자 생성 중...")
    users = [generate_test_user(i) for i in range(100)]

    # 통계 출력
    male_count = sum(1 for u in users if u["gender"] == "남성")
    female_count = sum(1 for u in users if u["gender"] == "여성")

    print(f"\n생성된 사용자:")
    print(f"  - 남성: {male_count}명")
    print(f"  - 여성: {female_count}명")

    # 나이대 분포
    age_groups = {"20대": 0, "30대": 0, "40대": 0}
    for user in users:
        birth_year = int(user["birth_date"][:4])
        age = 2024 - birth_year
        if age < 30:
            age_groups["20대"] += 1
        elif age < 40:
            age_groups["30대"] += 1
        else:
            age_groups["40대"] += 1

    print(f"\n나이대 분포:")
    for group, count in age_groups.items():
        print(f"  - {group}: {count}명")

    # 샘플 출력
    print(f"\n샘플 데이터 (처음 5명):")
    for i, user in enumerate(users[:5]):
        print(f"  {i+1}. {user['name']} ({user['gender']}, {user['birth_date']}, {user['birth_time']})")
        print(f"      사주: {user['saju_data']}")

    # Supabase에 삽입
    print(f"\n" + "=" * 50)
    print("Supabase에 데이터 삽입 중...")
    print("=" * 50)

    inserted = insert_users_to_supabase(users)

    print(f"\n완료! 총 {inserted}명의 테스트 사용자가 생성되었습니다.")

if __name__ == "__main__":
    main()
