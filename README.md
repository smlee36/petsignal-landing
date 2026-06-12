# 엄마 나 아퍼 — 랜딩 페이지

덱 브랜드(크림/코랄/네이비, Pretendard)에 맞춘 반응 측정용 랜딩. 결제의향(가격 노출 + 관심 플랜)과 걱정 부위를 수집한다.

## 구성
- `index.html` — 단일 파일 정적 페이지 (히어로 → 문제 → 인사이트 → 작동방식+부위지도 → 안전(진단아님) → 가격 → 사전예약 폼 → 클로징)
- `assets/` — 덱에서 추출한 이미지 (hero_dog / anatomy / petting)

## 로컬 미리보기
```bash
python3 -m http.server 4178 --directory landing
# http://localhost:4178
```

## 이메일/사전예약 수집 연결 (둘 중 하나)

현재 폼은 **데모 모드**다. `index.html`의 `action="https://formspree.io/f/REPLACE_WITH_YOUR_ID"`를 실제 값으로 바꾸면 작동한다.

### A) Formspree (가장 빠름, 무료 50건/월)
1. formspree.io 가입 → New Form → 폼 endpoint 복사 (`https://formspree.io/f/abcdwxyz`)
2. `index.html`에서 `REPLACE_WITH_YOUR_ID` 부분을 교체
3. 끝. 제출이 메일로 오고 대시보드에 쌓인다. (email / dog_age / interested_plan / concern 필드 자동 수집)

### B) Supabase (이미 쓰는 스택, 데이터 소유)
```sql
create table waitlist (
  id uuid default gen_random_uuid() primary key,
  email text not null,
  dog_age text, interested_plan text, concern text,
  created_at timestamptz default now()
);
alter table waitlist enable row level security;
create policy "anon insert" on waitlist for insert to anon with check (true);
```
그 후 폼 제출 핸들러를 `supabase.from('waitlist').insert(...)`로 교체 (anon key는 공개돼도 RLS insert-only라 안전).

## 배포 (Vercel, 정적)
```bash
cd landing
npx vercel        # 첫 실행 시 로그인 → 프로젝트 생성, 그대로 엔터
npx vercel --prod # 프로덕션 도메인 발급
```
또는 Vercel 대시보드에서 이 폴더를 드래그&드롭. (빌드 설정 불필요 — 순수 정적)

대안: Netlify drop(netlify.com/drop)에 `landing` 폴더 드래그, 또는 Cloudflare Pages.

## 반응 측정 체크리스트 (토닥 플레이북)
- [ ] Formspree/Supabase 연결
- [ ] 가격 3종 노출 → "이 가격이면 쓸래요"(스탠다드) 클릭률 = 핵심 결제의향 지표
- [ ] 걱정 부위 분포 = 어느 부위로 MVP 닫을지 검증 (가설: 피부·관절 상위)
- [ ] GA/Plausible 또는 Vercel Analytics 붙여 방문→제출 전환율
- [ ] 커뮤니티(강아지 카페/레딧 r/dogs/당근/오픈카톡)별 UTM 파라미터로 채널 반응 비교
