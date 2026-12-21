# wms-scanner
## 운영 방법 (2026-12)
- 원본 위치: `제품관리시스템/scanner/` (이 폴더가 GitHub 저장소 wms-scanner)
- `scanner-dev.html` = 테스트용. 앱 테스트 주소(/dev)에 `?scanner=dev` 를 붙이면 이 파일이 열린다.
- `scanner.html` = 실사용. 앱 실사용 주소(/exec)가 연다. **올리는 즉시 모든 사용자에게 반영된다.**
- 순서: scanner-dev.html 수정 → push → /dev?scanner=dev 로 확인 → `실사용반영.ps1` 실행
