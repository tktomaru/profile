# アルバム一覧用の縮小画像を docs/photo/<アルバム>/thumb/ に作る（ImageMagick が必要）
# 使い方: powershell -ExecutionPolicy Bypass -File tools/make-thumbs.ps1
# 作成済みのものは飛ばす。gif は対象外（アルバム定義で thumb: false を指定する）
$root = Join-Path $PSScriptRoot '../docs/photo'
foreach ($dir in Get-ChildItem $root -Directory) {
  $out = Join-Path $dir.FullName 'thumb'
  New-Item -ItemType Directory -Force $out | Out-Null
  foreach ($f in Get-ChildItem $dir.FullName -File) {
    if ($f.Extension -notmatch '^\.(jpe?g|png)$') { continue }
    $dst = Join-Path $out $f.Name
    if (Test-Path -LiteralPath $dst) { continue }
    & magick $f.FullName -auto-orient -thumbnail '640x480^>' -quality 80 $dst
    if ($LASTEXITCODE -ne 0) { Write-Error "変換に失敗: $($f.FullName)" }
  }
}
