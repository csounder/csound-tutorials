# The test of the Windows plugins on a machine of GitHub. The results go into the folder out
$ErrorActionPreference = 'Continue'; $here = $PSScriptRoot; New-Item -ItemType Directory -Force out | Out-Null; $out = (Resolve-Path out).Path; Start-Transcript "$out\log.txt"
$srv = Start-Process python -ArgumentList '-m', 'http.server', '8123', '--directory', "`"$here\site`"" -PassThru -WindowStyle Hidden; Start-Sleep 3
$dl = "$env:USERPROFILE\Downloads"; New-Item -ItemType Directory -Force $dl | Out-Null; Copy-Item "$here\site\Csound - Eight Bits and a Microphone DrB plugin.zip" $dl
$env:DRB_BASE = 'http://localhost:8123'
# in the PowerShell that every Windows has (5.1), with the same line as on the page
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm http://localhost:8123/install.ps1 | iex" *>&1 | Tee-Object "$out\install.txt"
foreach ($w in 'library', 'effects') { $env:DRB_WHAT = $w; powershell -NoProfile -ExecutionPolicy Bypass -Command "irm http://localhost:8123/install.ps1 | iex" *>&1 | Tee-Object -Append "$out\install.txt" }; $env:DRB_WHAT = ''
$dirs = "$env:CommonProgramFiles\VST3\Csound", "$env:LOCALAPPDATA\Programs\Common\VST3\Csound" | Where-Object { Test-Path $_ }; Get-ChildItem $dirs -Recurse | Select-Object FullName, Length | Format-Table -AutoSize | Out-String -Width 300 | Set-Content "$out\files.txt"
$ins = Get-ChildItem $dirs -Directory | Where-Object Name -match 'Eight' | Select-Object -First 1; $env:DRB_INSTRUMENT = "$($ins.FullName)\Contents\Resources\Instrument"; $env:DRB_LOG = '1'
& "$here\ownsound.exe" "$here\DrbShell.clap" 399 88200 src *>&1 | Tee-Object "$out\sound.txt"
$env:DRB_OUT = "$out\js.txt"; $env:DRB_JS = "webkit.messageHandlers.host.postMessage(['m',144,60,110]);JSON.stringify([document.title,self.DRBSHELL,isSecureContext,!!navigator.mediaDevices,!!document.querySelector('.sy-smp'),innerWidth,innerHeight])"
Push-Location $out; & "$here\winhost.exe" "$here\DrbShell.clap" *>&1 | Tee-Object "$out\window.txt"; Add-Type -AssemblyName System.Drawing; foreach ($b in Get-ChildItem *.bmp) { $i = [Drawing.Image]::FromFile($b.FullName); $i.Save(($b.FullName -replace 'bmp$', 'png'), [Drawing.Imaging.ImageFormat]::Png); $i.Dispose(); Remove-Item $b.FullName }; Pop-Location
# the same for the plugin with the whole Library, which reads its list from the site
$lib = Get-ChildItem $dirs -Directory | Where-Object Name -match 'Library' | Select-Object -First 1; $env:DRB_INSTRUMENT = "$($lib.FullName)\Contents\Resources\Instrument"; $env:DRB_OUT = "$out\js-library.txt"; $env:DRB_JS = "JSON.stringify([document.title,document.body.innerText.slice(0,300)])"
$lo = "$out\library"; New-Item -ItemType Directory -Force $lo | Out-Null; Push-Location $lo; & "$here\winhost.exe" "$here\DrbShell.clap" *>&1 | Tee-Object "$lo\window.txt"; foreach ($b in Get-ChildItem *.bmp) { $i = [Drawing.Image]::FromFile($b.FullName); $i.Save(($b.FullName -replace 'bmp$', 'png'), [Drawing.Imaging.ImageFormat]::Png); $i.Dispose(); Remove-Item $b.FullName }; Pop-Location
Remove-Item Env:DRB_INSTRUMENT, Env:DRB_JS
Invoke-WebRequest https://github.com/Tracktion/pluginval/releases/latest/download/pluginval_Windows.zip -OutFile pv.zip; Expand-Archive pv.zip pv -Force
foreach ($p in Get-ChildItem $dirs -Directory -Filter *.vst3) { $f = "$out\pluginval-$($p.BaseName -replace '\W+', '-').txt"; $q = Start-Process (Get-ChildItem pv -Recurse -Filter pluginval.exe | Select-Object -First 1).FullName -ArgumentList '--strictness-level', '6', '--timeout-ms', '120000', '--validate', "`"$($p.FullName)`"" -RedirectStandardOutput $f -PassThru -NoNewWindow; if (-not $q.WaitForExit(300000)) { $q.Kill(); 'too long' | Add-Content $f }; "pluginval $($p.BaseName) $($q.ExitCode)" | Tee-Object -Append "$out\result.txt" }
Stop-Process $srv -ErrorAction SilentlyContinue; Stop-Transcript; exit 0
