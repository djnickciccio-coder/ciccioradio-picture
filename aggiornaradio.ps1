$cartellaJazler = "C:\Jazler SOHO\Exports"
$cartellaRepo = "C:\Users\User\Documents\GitHub\ciccioradio-picture"
$fileTesto = "C:\Jazler SOHO\Exports\NowOnAir.txt"
$fileCover = "C:\Jazler SOHO\Exports\CurrentAlbumImage.jpg"

while ($true) {
  $srcTesto = Join-Path $cartellaJazler $fileTesto
  $srcCover = Join-Path $cartellaJazler $fileCover
  $dstTesto = Join-Path $cartellaRepo $fileTesto
  $dstCover = Join-Path $cartellaRepo $fileCover

  if ((Test-Path $srcTesto) -and (Test-Path $srcCover)) {
    Copy-Item -Path $srcTesto -Destination $dstTesto -Force
    Copy-Item -Path $srcCover -Destination $dstCover -Force
  }

  Set-Location $cartellaRepo
  $stato = git status --porcelain
  if ($stato) {
    git add .
    git commit -m "Aggiornamento brano in onda" | Out-Null
    git push origin main | Out-Null
  }

  Start-Sleep -Seconds 5
}