# Dr.B's Csound Instrument Library: makes a VST3 plugin for Windows from an instrument that you exported.
# In PowerShell:  irm https://csound-tutorials.netlify.app/catalog/plugin/install.ps1 | iex
# It puts the instrument together with a program that has Csound inside, and lays both into your folder for VST3 plugins. It changes nothing else.
function Install-DrB {
  param([string]$What = '')
  $ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
  $base = if ($env:DRB_BASE) { $env:DRB_BASE } else { 'https://csound-tutorials.netlify.app/catalog/plugin' }
  $keep = Join-Path $env:LOCALAPPDATA 'DrB Csound'; $W = Join-Path ([IO.Path]::GetTempPath()) ('drb-csound-' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
  [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  function Open-Zip($z, $to) { [IO.Compression.ZipFile]::ExtractToDirectory($z, $to) }
  function Get-File($u, $to) { (New-Object Net.WebClient).DownloadFile($u, $to) }
  try {
    if (-not [Environment]::Is64BitOperatingSystem) { Write-Host 'The plugins need a 64-bit Windows.'; return }
    New-Item -ItemType Directory -Force $W, "$W\many", "$W\shell", $keep | Out-Null
    if ($What -in 'library', 'effects') { $src = "$W\DrB $What.zip"; Get-File "$base/$What.zip" $src }
    elseif ($What) { $src = (Resolve-Path -LiteralPath $What).Path }
    else {
      $d = (Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders' -ErrorAction SilentlyContinue).'{374DE290-123F-4565-9164-39C4925E467B}'
      $d = if ($d) { [Environment]::ExpandEnvironmentVariables($d) } else { "$env:USERPROFILE\Downloads" }
      $f = Get-ChildItem -LiteralPath $d -ErrorAction SilentlyContinue | Where-Object { $_.Name -match ' DrB (plugin|app|group)' -and $_.Extension -notin '.crdownload', '.part', '.partial', '.tmp' } | Sort-Object LastWriteTime -Descending | Select-Object -First 1
      if (-not $f) { Write-Host "There is no exported instrument in $d. Export one in the Library first."; return }
      $src = $f.FullName
    }
    Write-Host ''; Write-Host (Split-Path $src -Leaf)
    if (Test-Path -LiteralPath $src -PathType Container) { $S = $src } else { $S = "$W\in"; Open-Zip $src $S }
    $n = 0; $g = Get-ChildItem -LiteralPath $S -Recurse -Filter group.txt | Select-Object -First 1
    if ($g) { foreach ($z in Get-ChildItem -LiteralPath $g.DirectoryName -Filter *.zip) { $n++; Open-Zip $z.FullName ("$W\many\{0:d3}" -f $n) } }
    else { $k = Get-ChildItem -LiteralPath $S -Recurse -Filter drb.txt | Select-Object -First 1; if (-not $k) { Write-Host 'This is not an instrument from the Library. Export it again.'; return }; $n = 1; Copy-Item -LiteralPath $k.DirectoryName "$W\many\001" -Recurse }
    Write-Host 'Getting the program with Csound for Windows (4 MB).'
    try { Get-File "$base/shell-windows.zip" "$W\shell.zip"; Copy-Item "$W\shell.zip" "$keep\shell-windows.zip" -Force }
    catch { if (Test-Path "$keep\shell-windows.zip") { Write-Host 'No internet: using the one from last time.'; Copy-Item "$keep\shell-windows.zip" "$W\shell.zip" } else { Write-Host 'It could not be loaded. Check your internet connection.'; return } }
    Open-Zip "$W\shell.zip" "$W\shell"
    # an administrator installs for everybody, and everybody else for himself or herself
    $admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
    $to = if ($admin) { "$env:CommonProgramW6432\VST3\Csound" } else { "$env:LOCALAPPDATA\Programs\Common\VST3\Csound" }
    New-Item -ItemType Directory -Force $to | Out-Null; $good = 0; $bad = @(); $i = 0; $name = ''
    foreach ($m in Get-ChildItem -LiteralPath "$W\many" -Directory | Sort-Object Name) {
      $i++; if ($n -gt 1) { Write-Host ''; Write-Host "$i of $n" }
      $name = "number $i"
      try {
        $k = Get-ChildItem -LiteralPath $m.FullName -Recurse -Filter drb.txt | Select-Object -First 1; $S = $k.DirectoryName; $v = @{}
        foreach ($l in [IO.File]::ReadAllLines($k.FullName, [Text.Encoding]::UTF8)) { $p = $l.Split("`t"); if ($p.Count -gt 1 -and -not $v.ContainsKey($p[0])) { $v[$p[0]] = $p[1] } }
        $name = ($v['name'] -replace '[\\/:*?"<>|]', '').Trim(' .'); $id = $v['id']; if (-not $name -or -not $id -or -not (Test-Path -LiteralPath "$S\Instrument\instrument.csd")) { throw 'It is not complete.' }
        $t = "$W\new$i\$name.vst3"; New-Item -ItemType Directory -Force "$t\Contents\x86_64-win", "$t\Contents\Resources" | Out-Null
        Copy-Item -LiteralPath "$W\shell\DrbShell.vst3" "$t\Contents\x86_64-win\$name.vst3"; Copy-Item -LiteralPath "$S\Instrument" "$t\Contents\Resources\Instrument" -Recurse; [IO.File]::WriteAllText("$t\Contents\Resources\drb-id.txt", $id)
        # an earlier version of the same instrument makes room
        foreach ($o in Get-ChildItem -LiteralPath $to -Directory -Filter *.vst3) { $q = "$($o.FullName)\Contents\Resources\drb-id.txt"; if ($o.Name -eq "$name.vst3" -or ((Test-Path -LiteralPath $q) -and [IO.File]::ReadAllText($q).Trim() -eq $id)) { Move-Item -LiteralPath $o.FullName "$W\old-$i-$($o.Name)" } }
        Copy-Item -LiteralPath $t $to -Recurse; Write-Host "Installed: $to\$name.vst3"; $good++
      } catch { $bad += "  $name ($($_.Exception.Message))" }
    }
    Write-Host ''
    if (-not $good) { Write-Host 'Nothing was installed. If your music program is open, close it, and paste the line again.' } else {
      if ($n -eq 1) { Write-Host "Done. $name" } else { Write-Host "Done. $good of $n are installed." }
      Write-Host 'Start your music program again. All plugins of the Library begin with the word Csound.'
      if (-not $admin) { Write-Host 'Ableton Live looks only in one folder. In Live: Settings, Plug-Ins, switch on "Use VST3 Plug-In Custom Folder", choose this folder, and press Rescan:'; Write-Host "  $to" }
      $wv = 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}', 'HKCU:\Software\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}' | Where-Object { (Get-ItemProperty $_ -ErrorAction SilentlyContinue).pv }
      if (-not $wv) { Write-Host ''; Write-Host 'One thing is missing: the window of the plugin needs Microsoft Edge WebView2. It is free: https://developer.microsoft.com/microsoft-edge/webview2/' }
    }
    if ($bad) { Write-Host 'These did not work:'; $bad | ForEach-Object { Write-Host $_ } }
  } catch { Write-Host "Something went wrong: $($_.Exception.Message)" }
  finally { Remove-Item -LiteralPath $W -Recurse -Force -ErrorAction SilentlyContinue }
}
$drbWhat = "$env:DRB_WHAT"; $env:DRB_WHAT = $null; Install-DrB $drbWhat
