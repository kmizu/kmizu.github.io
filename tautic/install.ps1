# Tautic has moved to https://github.com/tautic-lang/tautic
# This address keeps working: it runs the installer from the new site.
[Net.ServicePointManager]::SecurityProtocol =
  [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
Invoke-RestMethod -UseBasicParsing https://tautic-lang.github.io/tautic/install.ps1 -ErrorAction Stop | Invoke-Expression
