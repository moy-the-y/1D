<#
.SYNOPSIS
    Use up/down arrow, esc, and enter to select an option in any given string[]
.DESCRIPTION
    Return value: the index of the option that user picked or '-1'
    !NOTE: If esc pressed, function will return '-1'   
#>
function SelectInArr {
    param (
        [string[]]$OptionsArr, [string]$title = ""
    )
    $selectedIndex = 0
    $confirmedIndex = -999
    $count = $OptionsArr.Count
    $hasConfirmed = $false
    $UP_ARROW = [ConsoleKey]::UpArrow
    $DOWN_ARROW = [ConsoleKey]::DownArrow
    $ESC = [ConsoleKey]::Escape
    $ENTER = [ConsoleKey]::Enter

    Clear-Host
    while ($hasConfirmed -eq $false) {
        Write-Host $title
        for ($i = 0; $i -lt $OptionsArr.Count; $i++) {
            if ($i -eq $selectedIndex) {
                Write-Host "$($OptionsArr[$i])<--"
            }
            else {
                Write-Host $($OptionsArr[$i])
            }
        }

        $key = [console]::readKey().Key
        switch ($key) {
            $UP_ARROW { 
                $selectedIndex-- 
            }
            $DOWN_ARROW { 
                $selectedIndex++ 
            }
            $ESC {
                $confirmedIndex = -1
                $hasConfirmed = $true 
            }
            $ENTER {
                $confirmedIndex = $selectedIndex
                $hasConfirmed = $true 
            }
        }

        if ($selectedIndex -ge $count) {
            $selectedIndex = 0
        }
        elseif ($selectedIndex -lt 0) {
            $selectedIndex = $count - 1
        }

        Clear-Host
    }

    return $confirmedIndex
}


Export-ModuleMember -Function *