# RobloxRhythm Rojo 설정 가이드

로조(Rojo)를 사용하여 로컬 파일 시스템의 스크립트를 Roblox Studio와 동기화할 수 있도록 설정이 완료되었습니다.

## 📁 구성 요소 및 폴더 구조
* **`default.project.json`**: Rojo 프로젝트 설정 파일
* **`rojo.exe`**: Rojo CLI 실행 파일 (현재 디렉토리에 설치됨)
* **`src/`**: 로컬 소스 코드 디렉토리
  * `client/StarterCharacterScripts/Notetest.client.lua` (로컬 스크립트)
  * `shared/Modules/` (모듈 스크립트들: `NoteData.lua`, `NoteModule.lua`, `SongData.lua`)
  * `server/GameManager.server.lua` (서버 스크립트)

## 🚀 사용법

### 1. Rojo 서버 실행하기
터미널(PowerShell 또는 VS Code 터미널)에서 아래 명령어를 실행하여 Rojo 동기화 서버를 켭니다.
```powershell
.\rojo.exe serve
```

### 2. Roblox Studio에서 동기화 연결하기
1. Roblox Studio에서 `hd0216.rbxlx` 파일을 엽니다.
2. 플러그인(Plugins) 탭에서 **Rojo** 플러그인을 클릭하여 엽니다.
   *(Rojo 플러그인은 이미 `$env:LOCALAPPDATA\Roblox\Plugins` 폴더에 설치되어 있어 Studio를 재시작하면 자동으로 로드됩니다!)*
3. Rojo 플러그인 패널에서 **Connect** 버튼을 클릭합니다.
4. 이제 VS Code 등 로컬 편집기에서 코드 수정 후 저장하면 Roblox Studio로 실시간 자동 동기화됩니다!
