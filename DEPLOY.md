# Vercel 배포 가이드

이 폴더를 Vercel에 배포하는 방법입니다.

## 방법 1: Vercel CLI로 배포 (가장 빠름)

### 1. Node.js 설치 확인
터미널에서 확인:
```bash
node -v
npm -v
```
없다면 [nodejs.org](https://nodejs.org/)에서 LTS 버전 설치.

### 2. Vercel CLI 설치 및 로그인
```bash
npm i -g vercel
vercel login
```
브라우저가 열리면 GitHub/이메일로 로그인.

### 3. 프로젝트 폴더에서 배포
```bash
cd "g:\내 드라이브\AI\커서\company_website\introduce"
vercel
```
처음 실행 시:
- **Set up and deploy?** → `Y`
- **Which scope?** → 본인 계정 선택
- **Link to existing project?** → `N`
- **Project name?** → 그냥 Enter (또는 원하는 이름 입력)
- **In which directory is your code?** → `./` 그대로 Enter

완료되면 **Production URL** 이 나옵니다 (예: `https://introduce-xxx.vercel.app`).

### 4. 이후 업데이트 배포
코드 수정 후 같은 폴더에서:
```bash
vercel --prod
```
`--prod` 는 프로덕션(실제 도메인)에 반영할 때 사용.

---

## 방법 2: GitHub 연동 후 배포 (자동 배포)

### 1. GitHub에 저장소 만들기
- [github.com/new](https://github.com/new) 에서 새 저장소 생성 (예: `my-introduce`)
- 로컬에서 Git 초기화 후 푸시:
```bash
cd "g:\내 드라이브\AI\커서\company_website\introduce"
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/본인아이디/저장소이름.git
git push -u origin main
```

### 2. Vercel에서 프로젝트 연결
- [vercel.com](https://vercel.com) 로그인
- **Add New...** → **Project**
- **Import Git Repository** 에서 방금 만든 저장소 선택
- **Root Directory** → `./` (그대로)
- **Framework Preset** → Other (또는 그대로)
- **Deploy** 클릭

이후 저장소에 `git push` 할 때마다 자동으로 배포됩니다.

---

## 참고
- 정적 사이트(HTML/CSS/JS)이므로 빌드 없이 그대로 배포됩니다.
- 커스텀 도메인은 Vercel 대시보드 → 프로젝트 → **Settings** → **Domains** 에서 추가할 수 있습니다.
