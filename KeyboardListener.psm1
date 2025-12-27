Add-Type -MemberDefinition @"
[DllImport("user32.dll")]
public static extern short GetAsyncKeyState(int vKey);
"@ -Name "User32" -Namespace "Win32" -PassThru
function IsSpacePressed {
  return ([Win32.User32]::GetAsyncKeyState(32) -ne 0)
}

function IsEscPressed {
  return ([Win32.User32]::GetAsyncKeyState(27) -ne 0)
}
function IsLeftPressed {
  return ([Win32.User32]::GetAsyncKeyState(37) -ne 0)
}
function IsRightPressed {
  return ([Win32.User32]::GetAsyncKeyState(39) -ne 0)
}

Export-ModuleMember *