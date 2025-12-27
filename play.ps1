$art1=cat .\pres1.txt -raw
$text1='In the year [2279], humanity has become a multi-planetary species. You are a physicist at SpaceFront Corp.'
$art2=cat .\pres2.txt -raw
$text2='On a survey of a new colony planet, you triggered a wormhole. It dragged you into a [one-dimensional] universe with only two directions. Astonishingly, you survived and kept communication with your company.'
$art3=cat .\pres3.txt -raw
$text3='The Corp. will airdrop special-designed [1-D kit] for you. Yet, the wait for extraction is unknown...'

$howtoplay=cat .\howtoplay.txt -raw

$presCount=0
$texts=@($text1,$text2,$text3); $presentations=@($art1,$art2,$art3)

clear;
if('y' -eq (read-host 'Read Tutorial? Y/N')) { write-host -foregroundcolor darkgray $howtoplay "`n"; pause}

while($presCount -lt 3){
	$suf=@('█','█',' ',' ')
    $i=0;$str='';
    ($texts[$presCount]).ToCharArray()|foreach{
     clear
     $str+=$_
	 write-host $($presentations[$presCount]) -ForegroundColor Green;
     Write-Host -NoNewline ">> $str$($suf[$i])" -ForegroundColor Yellow;sleep -Milliseconds 20;$i=($i+1)%($suf.Count)
    }
    sleep 1;
	
	$presCount++
}
