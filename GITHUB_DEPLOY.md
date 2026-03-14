# GitHub로 Vercel 배포하기

GitHub 저장소에 코드를 올리고, Vercel이 자동으로 배포하도록 연결하는 방법입니다.  
한 번 연결해 두면 **`git push` 할 때마다 자동으로 사이트가 갱신**됩니다.

---

## 1단계: Git 설치 확인

PowerShell 또는 CMD에서:

```powershell
git --version
```

- **버전이 나오면** → 다음 단계로 이동
- **'git'을 찾을 수 없음** → [git-scm.com](https://git-scm.com/download/win) 에서 Windows용 Git 설치 후 터미널 다시 열기

---

## 2단계: GitHub에 저장소 만들기

1. **GitHub 로그인** 후 [github.com/new](https://github.com/new) 접속
2. **Repository name** 에 저장소 이름 입력 (예: `my-introduce`, `introduce-page`)
3. **Public** 선택
4. **Add a README file** 등은 체크하지 않고 **Create repository** 클릭
5. 생성된 페이지에서 **저장소 주소** 복사  
   - 예: `https://github.com/본인아이디/my-introduce.git`

---

## 3단계: 로컬 프로젝트를 GitHub에 올리기

프로젝트 폴더(`introduce`)에서 터미널을 열고 아래를 **순서대로** 실행하세요.  
`본인아이디`와 `저장소이름`은 2단계에서 만든 것으로 바꿉니다.

```powershell
cd "g:\내 드라이브\AI\커서\company_website\introduce"

git init
git add .
git commit -m "Initial commit: 자기소개 페이지"

git branch -M main
git remote add origin https://github.com/본인아이디/저장소이름.git
git push -u origin main
```

- **처음 `git push` 시** GitHub 로그인 창이 뜨면 로그인(또는 토큰 입력)
- 완료되면 GitHub 저장소 페이지에서 파일들이 보이면 성공

---

## 4단계: Vercel에 GitHub 연결

1. **[vercel.com](https://vercel.com)** 접속 후 로그인 (GitHub 계정으로 로그인 추천)
2. 오른쪽 상단 **Add New...** → **Project** 클릭
3. **Import Git Repository** 목록에서 방금 푸시한 저장소 선택  
   - 안 보이면 **Configure GitHub App** / **Grant Access** 로 저장소 접근 허용
4. **Import** 클릭
5. 설정 화면에서:
   - **Project Name**: 원하는 주소 이름 (예: `introduce`)
   - **Root Directory**: `./` 그대로 (변경 안 함)
   - **Framework Preset**: **Other** (또는 그대로 두기)
   - **Build and Output Settings**: 수정 안 함 (정적 사이트라 빌드 없음)
6. **Deploy** 클릭

몇십 초 후 **Congratulations** 화면과 함께 사이트 URL이 나옵니다.  
예: `https://introduce-xxx.vercel.app`

---

## 5단계: 이후 업데이트 배포

코드를 수정한 뒤, 같은 폴더에서:

```powershell
cd "g:\내 드라이브\AI\커서\company_website\introduce"
git add .
git commit -m "설명 메시지 (예: 프로필 문구 수정)"
git push
```

`git push` 만 하면 Vercel이 자동으로 새 버전을 배포합니다.  
1–2분 후 사이트에 반영됩니다.

---

## 요약

| 단계 | 할 일 |
|------|--------|
| 1 | Git 설치 확인 |
| 2 | GitHub에서 새 저장소 생성 |
| 3 | `git init` → `git add .` → `git commit` → `git remote` → `git push` |
| 4 | Vercel에서 해당 저장소 Import → Deploy |
| 5 | 이후에는 `git push` 만 하면 자동 배포 |

---

## 참고

- **커스텀 도메인**: Vercel 대시보드 → 프로젝트 선택 → **Settings** → **Domains** 에서 추가
- **배포 기록**: Vercel 대시보드 → 프로젝트 → **Deployments** 에서 확인
