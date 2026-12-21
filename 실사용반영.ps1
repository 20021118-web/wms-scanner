# scanner-dev.html 로 테스트를 마친 뒤 실행: DEV 표시 줄을 빼고 scanner.html 로 복사 → GitHub 반영
# (scanner.html 은 실사용 화면이 바로 쓰는 파일이다)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
$t = [IO.File]::ReadAllText("$PSScriptRoot\scanner-dev.html", [Text.Encoding]::UTF8)
$t = [regex]::Replace($t, '<div style="background:#DC2626[^\n]*DEV 스캐너[^\n]*</div>\r?\n\s*', '')
if ($t -match 'DEV 스캐너') { throw "DEV 표시 줄을 지우지 못했습니다. 중단합니다." }
[IO.File]::WriteAllText("$PSScriptRoot\scanner.html", $t, (New-Object Text.UTF8Encoding $false))
git add scanner.html
git commit -m "실사용 반영: scanner-dev.html → scanner.html"
git push origin main
Write-Host "반영 완료. 1~2분 뒤 GitHub Pages 에 적용됩니다."
