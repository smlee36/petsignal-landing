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

## 이메일/사전예약 수집 연결 (Supabase — 선택됨)

폼은 `@supabase/supabase-js`로 `waitlist` 테이블에 insert하도록 배선돼 있다. **2단계만 하면 켜진다:**

1. **테이블 생성** — Supabase 대시보드 → SQL Editor에 `supabase_setup.sql` 붙여넣고 Run.
2. **키 입력** — `index.html` 상단 스크립트의
   - `REPLACE_SUPABASE_URL` → 프로젝트 URL (`https://xxxx.supabase.co`)
   - `REPLACE_SUPABASE_ANON_KEY` → anon(public) key
   둘 다 **공개값**이며, 테이블 RLS가 insert-only라 노출돼도 안전(조회·수정·삭제 불가).
3. 커밋·푸시 → GitHub Pages 자동 재배포.
   ```bash
   git add -A && git commit -m "wire supabase" && git push
   ```

키 미입력 시에는 **데모 모드**로 동작(성공 화면만 표시, 콘솔에 데이터 로그).
수집 필드: `email / dog_age / interested_plan / concern / source(utm_source)`.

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
