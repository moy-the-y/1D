if($bgm-ne$null){$bgm.stop();$bgm.close();$bgm=$null;}
"Loading modules..."
import-module .\KeyboardListener.psm1
Import-Module .\UserInput.psm1
Import-Module .\CommandLineMusicPlayer.psm1
"Initializing game..."
$p=50;$pc='@';$lr='l';$wp=0;$lproj=@('·','⁚','⁝','*','-','~','<','{');$rproj=@('·','⁚','⁝','*','-','~','>','}');$lv=0;$ammo=100;$k=0;
$lvReq=@(5,15,30,50,75,110,150,200,250,300,350,400)
$mag=3;$b=$mag;$tLoad=10;$tlc=0; $NEK=cat .\art.txt -Raw
$h=[Console]::WindowHeight-1;$w=[Console]::WindowWidth;$down="`n"*($h-6);
$cPool=@('white','blue','red','magenta','darkgreen','yellow','darkred','darkgray','darkblue','gray');$col=0;
$l=@(); 1..$w|foreach{if($_-eq$p){$l+=$pc}else{$l+=' '}};$t=[System.Diagnostics.Stopwatch]::new()
$e=@(1,-2) + (2..60);$er=@();1..400|foreach{$er+=random ($e.count)};$eri=0;$ec='𖠀';$t.Start()

$bgm=Get-Item .\bgm.mp3;$bgm=New-ReadyPlayerObject -MediaFileFullPath ($bgm.FullName);$bgm.play();
& .\play.ps1
while($true){
 $eri=($eri+1)%($er.count);if($er[$eri]-le1){$l[($e[($er[$eri])])]=$ec}

 if(IsLeftPressed){$l[$p]=' ';$p=$p-1-le1?1:$p-1;$l[$p]=$pc;$lr='l'}
 elseif(IsRightPressed){$l[$p]=' ';$p=$p+1-ge($w-2)?($w-2):$p+1;$l[$p]=$pc;$lr='r'}
 elseif($ammo-gt0-and$b-gt0-and(IsSpacePressed)){$ammo--;$b--;
  if($lr-eq'l'){$l[($p-1)]=$lproj[$wp]}else{$l[($p+1)]=$rproj[$wp];}}
 if($b-lt$mag){$tlc++;if($tlc-ge$tLoad){$tlc=0;$b++}}

 for($i=0;$i-lt$l.Count;$i++){if($l[$i]-eq'X'){$l[$i]=' '}}
 for($i=1;$i-lt$p;$i++){$_=$l[$i];if($lproj.Contains($_)){$l[$i]=' ';
  if($l[($i-1)]-ne$ec){$l[($i-1)]=$_}else{$l[($i-1)]='X';$k++}}}
 for($i=($l.count-1);$i-gt$p;$i--){$_=$l[$i];if($rproj.Contains($_)){$l[$i]=' ';
  if($l[($i+1)]-ne$ec){$l[($i+1)]=$_}else{$l[($i+1)]='X';$k++}}}
 for($i=$p-1;$i-gt0;$i--){$_=$l[$i];if($_-eq$ec){$l[$i]=' ';$l[($i+1)]=$_}}
 for($i=$p+1;$i-lt$l.count;$i++){$_=$l[$i];if($_-eq$ec){$l[$i]=' ';$l[($i-1)]=$_}}
 $l[0]=' ';$l[-1]=' '

 $down;Write-Host "level:$lv | weapon:$($rproj[$wp]) | ammo:$ammo | KILLs:$k | time:$($t.Elapsed) | mag:[$('■'*$b)$(' '*($mag-$b))]`n`n" -ForegroundColor DarkYellow;
 $cat='';$l|foreach{$cat+=$_};Write-Host $cat -ForegroundColor $cPool[$col]; Write-Host $('='*$w) -ForegroundColor $cPool[$col];$col=($col+1)%($lv+1)

 if($l[$p]-eq$ec){"+ G a m e  O v e r +";break}
 $lvup='Level+++   [warning]:Abnormal time-acceleration detected.   [notice]:NEK has been air-dropped.';$lvupSuf=@('█','█',' ',' ')
 if($lv-ne($lproj.Count-1)-and$k-ge(($lvReq[$lv])*0.5)){$lv++;$i=0;$str='';$lvup.ToCharArray()|foreach{
  clear;$str+=$_;$down;Write-Host -NoNewline "$str$($lvupSuf[$i])" -ForegroundColor Yellow;sleep -Milliseconds 15;$i=($i+1)%($lvupSuf.Count)};sleep 1;
  $sel = SelectInArr -OptionsArr @('[nanoprint 40 ammo]','[rebuild weapon]','[upgrade magzine size]','[optimize autoreload system]') -title $NEK
  if($sel-eq0){$ammo+=40}elseif($sel-eq1){$wp++;}elseif($sel-eq2){$mag+=2}elseif($sel-eq3){$tLoad--}
 }
 sleep -Milliseconds (30-$lv*4);clear
}
pause