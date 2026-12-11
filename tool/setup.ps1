# Run once from repo root in PowerShell. Needs Flutter stable on PATH.
param([string]$Org = "io.github.bk09")   # app ID becomes $Org.samjho - PERMANENT once on Play
$ErrorActionPreference = "Stop"
if (-not (Test-Path apps/samjho_app/android)) {
  flutter create --org $Org --project-name samjho --platforms android tmp_android_gen
  Move-Item tmp_android_gen/android apps/samjho_app/android
  Remove-Item -Recurse -Force tmp_android_gen
}
Push-Location apps/samjho_app
flutter pub add flutter_riverpod go_router intl material_ui
Pop-Location
flutter pub get
Write-Host "Done. Run: dart run melos run analyze; dart run melos run test"
