{
import-module .\KeyboardListener.psm1
$p=50;$pc='@';$lr='l';$lproj=@('<','{');$rproj=@('>','}');$lv=1;$ammo=100;$k=0;
$mag=5;$b=$mag;$tLoad=10;$tlc=0;
$h=[Console]::WindowHeight-1;$w=[Console]::WindowWidth
$l=@(); 1..$w|foreach{if($_-eq$p){$l+=$pc}else{$l+=' '}};$t=[System.Diagnostics.Stopwatch]::new()
$e=@(1,-2) + (2..35);$er=@();1..200|foreach{$er+=random ($e.count)};$eri=0;$ec='M';$t.Start()
while($true){
 $eri=($eri+1)%($er.count);if($er[$eri]-le1){$l[($e[($er[$eri])])]=$ec}

 if(IsLeftPressed){$l[$p]=' ';$p=$p-1-le1?1:$p-1;$l[$p]=$pc;$lr='l'}
 elseif(IsRightPressed){$l[$p]=' ';$p=$p+1-ge($w-2)?($w-2):$p+1;$l[$p]=$pc;$lr='r'}
 elseif($ammo-gt0-and$b-gt0-and(IsSpacePressed)){$ammo--;$b--;
  if($lr-eq'l'){$l[($p-1)]=$lproj[$lv]}else{$l[($p+1)]=$rproj[$lv];}}
 if($b-lt$mag){$tlc++;if($tlc-ge$tLoad){$tlc=0;$b++}}

 for($i=1;$i-lt$p;$i++){$_=$l[$i];if($lproj.Contains($_)){$l[$i]=' ';
  if($l[($i-1)]-ne$ec){$l[($i-1)]=$_}else{$l[($i-1)]=' ';$k++}}}
 for($i=($l.count-1);$i-gt$p;$i--){$_=$l[$i];if($rproj.Contains($_)){$l[$i]=' ';
  if($l[($i+1)]-ne$ec){$l[($i+1)]=$_}else{$l[($i+1)]=' ';$k++}}}
 for($i=$p-1;$i-gt0;$i--){$_=$l[$i];if($_-eq$ec){$l[$i]=' ';$l[($i+1)]=$_}}
 for($i=$p+1;$i-lt$l.count;$i++){$_=$l[$i];if($_-eq$ec){$l[$i]=' ';$l[($i-1)]=$_}}
 $l[0]=' ';$l[-1]=' '

 "`n"*($h-6);Write-Host "level:$lv | weapon:$($rproj[$lv]) | ammo:$ammo | KILLs:$k | time:$($t.Elapsed) | mag:[$('*'*$b)$(' '*($mag-$b))]`n";
 $cat='';$l|foreach{$cat+=$_};$cat;'='*$w

 if($l[$p]-eq$ec){"game over";break}
 sleep -Milliseconds 25;clear
}
}
