@echo off
setlocal
set "MUSIC_FILE=%~f0"
set "MUSIC_MODE=%~1"
powershell.exe -NoProfile -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:MUSIC_FILE,[Text.Encoding]::UTF8); & ([scriptblock]::Create(($s -split '#PLAYER#\r?\n',2)[1]))"
exit /b
#PLAYER#
if($env:MUSIC_MODE -ne 'check' -and $env:MUSIC_DETACHED -ne '1'){
 $proc=New-Object System.Diagnostics.ProcessStartInfo
 $proc.FileName=Join-Path $PSHOME 'powershell.exe'
 $proc.UseShellExecute=$false
 $proc.CreateNoWindow=$true
 $proc.EnvironmentVariables['MUSIC_DETACHED']='1'
 $proc.Arguments='-NoProfile -STA -Command "$s=[IO.File]::ReadAllText($env:MUSIC_FILE,[Text.Encoding]::UTF8); & ([scriptblock]::Create(($s -split ''#PLAYER#\r?\n'',2)[1]))"'
 $child=[System.Diagnostics.Process]::Start($proc)
 $child.Dispose()
 return
}
Add-Type -AssemblyName System.Windows.Forms,System.Drawing
[Windows.Forms.Application]::EnableVisualStyles()
$exe=Join-Path $env:APPDATA 'Spotify\Spotify.exe'
$session=(Get-Process -Id $PID).SessionId
function Get-Players {
 Get-Process Spotify -ErrorAction SilentlyContinue | Where-Object SessionId -eq $session
}
$form=New-Object Windows.Forms.Form
$form.Text='桌面音乐'
$form.ClientSize=New-Object Drawing.Size(460,228)
$form.StartPosition='CenterScreen'
$form.Font=New-Object Drawing.Font('Microsoft YaHei UI',10)
$form.BackColor=[Drawing.Color]::FromArgb(24,27,31)
$form.ForeColor=[Drawing.Color]::White
$form.MaximizeBox=$false
$form.FormBorderStyle='FixedSingle'
function New-TextLine($y,$h,$msg){
 $l=New-Object Windows.Forms.Label
 $l.SetBounds(22,$y,416,$h)
 $l.Text=$msg
 $form.Controls.Add($l)
 return $l
}
$title=New-TextLine 18 32 'Spotify  桌面版'
$title.Font=New-Object Drawing.Font('Microsoft YaHei UI',14,[Drawing.FontStyle]::Bold)
$status=New-TextLine 60 62 ''
$btn=New-Object Windows.Forms.Button
$btn.SetBounds(22,125,210,38)
$btn.FlatStyle='Flat'
$btn.BackColor=[Drawing.Color]::FromArgb(93,226,157)
$btn.ForeColor=[Drawing.Color]::Black
$form.Controls.Add($btn)
$tip=New-TextLine 179 46 'OOPZ  →  伴奏  →  更多音源  →  Spotify Premium'
$script:player=$null
function Start-Player {
 try {
  if(Get-Players){
   $status.Text='Spotify 已在单独运行。请从托盘退出 Spotify，再点下方按钮。'
   $btn.Text='已退出，启动桌面版'
   return
  }
  $script:player=Start-Process -FilePath $exe -WorkingDirectory (Split-Path $exe) -PassThru -ErrorAction Stop
  $status.Text='已启动原版 Spotify。先暂停播放，选好音源后再播放。点 × 可收起到托盘。'
  $btn.Text='等待播放器退出'
  $btn.Enabled=$false
 }catch{$status.Text=$_.Exception.Message}
}
$btn.Text='启动桌面版'
$btn.Add_Click({Start-Player})
$timer=New-Object Windows.Forms.Timer
$timer.Interval=1500
$timer.Add_Tick({
 if($script:player -and $script:player.HasExited){
  $script:player=$null
  $status.Text='播放器进程已退出。可重新启动。'
  $btn.Text='启动桌面版'
  $btn.Enabled=$true
 }
})
$form.Add_Shown({Start-Player; $timer.Start()})
if($env:MUSIC_MODE -eq 'check'){if(!(Test-Path $exe)){throw 'Missing Spotify'}; Write-Output $form.Text; return}
$tray=New-Object Windows.Forms.NotifyIcon
$tray.Text='桌面音乐 · 双击恢复，右键退出'
$icon=$null
try { $icon=[Drawing.Icon]::ExtractAssociatedIcon($exe) } catch {}
if($icon){$tray.Icon=$icon}else{$tray.Icon=[Drawing.SystemIcons]::Application}
$menu=New-Object Windows.Forms.ContextMenuStrip
$showItem=$menu.Items.Add('显示桌面音乐')
$quitItem=$menu.Items.Add('退出启动器（保留 Spotify）')
$tray.ContextMenuStrip=$menu
$script:quitting=$false
function Show-MusicWindow {
 $form.Show()
 $form.WindowState='Normal'
 $form.Activate()
 $tray.Visible=$false
}
$tray.Add_MouseDoubleClick({param($sender,$eventArgs)
 if($eventArgs.Button -eq [Windows.Forms.MouseButtons]::Left){Show-MusicWindow}
})
$showItem.Add_Click({Show-MusicWindow})
$quitItem.Add_Click({
 $script:quitting=$true
 $form.Close()
})
$form.Add_FormClosing({param($sender,$eventArgs)
 if(!$script:quitting -and $eventArgs.CloseReason -eq [Windows.Forms.CloseReason]::UserClosing){
  $eventArgs.Cancel=$true
  $tray.Visible=$true
  $form.Hide()
 }
})
try {
 [Windows.Forms.Application]::Run($form)
} finally {
 $tray.Visible=$false
 $tray.Dispose()
 $menu.Dispose()
 if($icon){$icon.Dispose()}
 $timer.Dispose()
}
