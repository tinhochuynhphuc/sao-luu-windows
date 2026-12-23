<#
  sao-luu.ps1 - Sao lưu dữ liệu quan trọng ra ổ cứng rời.
  Script KHÔNG BAO GIỜ xóa file ở ổ đích: chỉ chép thêm file mới và file đã sửa.
  File bị xóa trên máy vẫn còn nguyên trong bản sao lưu.

  Cách chạy (PowerShell):
    powershell -ExecutionPolicy Bypass -File .\sao-luu.ps1 -O E
  -O       : ký tự ổ cứng rời (ví dụ E)
  -ThuMuc  : danh sách thư mục cần sao lưu (mặc định bên dưới)
#>
param(
  [Parameter(Mandatory = $true)][string]$O,
  [string[]]$ThuMuc = @(
    "$HOME\Documents",
    "$HOME\Desktop",
    "$HOME\Pictures",
    "$HOME\Downloads",
    "D:\Ai",
    "C:\Ai"
  )
)

$ErrorActionPreference = "Stop"
$O = $O.TrimEnd(':', '\')
$goc = "${O}:\"
if (-not (Test-Path $goc)) { Write-Host "Khong thay o $goc. Cam o cung roi va kiem tra lai ky tu o." -ForegroundColor Red; exit 1 }

$dich = Join-Path $goc ("SaoLuu\" + $env:COMPUTERNAME)
$log  = Join-Path $goc ("SaoLuu\nhat-ky-" + (Get-Date -Format "yyyy-MM-dd_HH-mm") + ".txt")
New-Item -ItemType Directory -Force -Path $dich | Out-Null

# Bo qua thu muc rac, cache, thu vien tai lai duoc
$boQuaThuMuc = @("node_modules", ".venv", "venv", "__pycache__", ".cache", "cache", "Temp", ".gradle", "build", "dist", "models")

$tong = 0
foreach ($nguon in $ThuMuc) {
  if (-not (Test-Path $nguon)) { Write-Host "Bo qua (khong co): $nguon" -ForegroundColor DarkGray; continue }
  $ten = ($nguon -replace '[:\\]+', '_').Trim('_')
  $d = Join-Path $dich $ten
  Write-Host "Dang chep: $nguon  ->  $d" -ForegroundColor Cyan
  # /E chep ca thu muc con; KHONG dung /MIR hay /PURGE nen khong xoa gi o dich
  # /XO bo qua file cu hon ban da co; /R:1 /W:2 thu lai nhanh; /XJ tranh vong lap junction
  robocopy $nguon $d /E /XO /R:1 /W:2 /XJ /FFT /NP /XD $boQuaThuMuc /XF '*.tmp' '~$*' /LOG+:$log | Out-Null
  if ($LASTEXITCODE -ge 8) { Write-Host "  Co loi khi chep $nguon, xem nhat ky: $log" -ForegroundColor Yellow }
  $tong++
}

Write-Host ""
Write-Host "Xong. Da sao luu $tong thu muc vao $dich" -ForegroundColor Green
Write-Host "Nhat ky: $log"
Write-Host "Nho: rut o cung roi ra va cat di sau khi xong." -ForegroundColor Yellow
