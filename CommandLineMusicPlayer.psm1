function New-ReadyPlayerObject {
    param (
        [string]$MediaFileFullPath
    )
    $player = New-Object System.Windows.Media.MediaPlayer
    
    $prefix = "file:///";
    $uri = $prefix + $MediaFileFullPath
    $player.Open([Uri]$uri)

    $player.Volume = 0.5
    
    return $player;
}

Add-Type -AssemblyName PresentationCore
Export-ModuleMember -Function *