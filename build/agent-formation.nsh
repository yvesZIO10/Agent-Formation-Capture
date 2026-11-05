; Agent-Formation : l'agent installé avec la capture.
; - Il démarre à chaque ouverture de session, sans console (conhost --headless).
; - Il répond aux liens agent-formation:// de la plateforme, et demande toujours l'accord de la personne.
; Tout est pour l'utilisateur courant (HKCU) : aucun réglage du système n'est touché.

!include x64.nsh

!define AF_AGENT '"$SYSDIR\conhost.exe" --headless "$INSTDIR\resources\agent\agent-formation.exe"'

!macro customInit
  ; Une mise à jour remplace l'agent : celui qui tourne doit s'arrêter avant la copie.
  nsExec::Exec '"$SYSDIR\taskkill.exe" /IM agent-formation.exe /F'
!macroend

!macro customInstall
  WriteRegStr HKCU "Software\Classes\agent-formation" "" "URL:Agent-Formation"
  WriteRegStr HKCU "Software\Classes\agent-formation" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\agent-formation\shell\open\command" "" '${AF_AGENT} lien "%1"'
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Agent-Formation" '${AF_AGENT} servir'
  ; L'installateur est en 32 bits : sans cela, Windows chercherait conhost.exe dans SysWOW64, où il n'existe pas.
  ${DisableX64FSRedirection}
  Exec '${AF_AGENT} servir'
  ${EnableX64FSRedirection}
!macroend

!macro customUnInstall
  nsExec::Exec '"$SYSDIR\taskkill.exe" /IM agent-formation.exe /F'
  DeleteRegKey HKCU "Software\Classes\agent-formation"
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Agent-Formation"
!macroend
