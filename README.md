# 현대글로비스 럭비단 터치럭비 선수 모집

- `index.html` 참가 신청 · `rulebook.html` FIT 룰북 · `studio.html` 3D 룰 체험
- GitHub Pages: Settings → Pages → Branch `main` / `(root)`
- 신청서 저장: Supabase SQL Editor에서 `supabase.sql` 실행 → `index.html`의 `window.SUPA`에 Project URL과 publishable key 입력

## 신청서 관리자 페이지
- 주소: `/admin.html` (사이트에 링크 없음, 검색 노출 안 함)
- 관리자 추가: Supabase 대시보드 → Authentication → Users → Add user (이메일·비밀번호, Auto Confirm) → 같은 이메일을 `touch_admins` 표에 추가
