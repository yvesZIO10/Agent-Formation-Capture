; Agent-Formation : l'agent installé avec la capture.
; - Il démarre à chaque ouverture de session, sans console (conhost --headless), par un raccourci du dossier
;   Démarrage : au premier essai, Windows a ignoré sans un mot l'entrée équivalente de la clé Run.
; - Il répond aux liens agent-formation:// de la plateforme, et demande toujours l'accord de la personne.
; Tout est pour l'utilisateur courant (HKCU) : aucun réglage du système n'est touché.

!include x64.nsh

!define AF_AGENT '"$SYSDIR\conhost.exe" --headless "$INSTDIR\resources\agent\agent-formation.exe"'

!macro customInit
  ; Une mise à jour remplace l'agent : celui qui tourne doit s'arrêter avant la copie.
  nsExec::Exec '"$SYSDIR\taskkill.exe" /IM agent-formation.exe /F'
!macroend

!macro customInstall
  WriteRegStr HKCU "Software\Classes\agent-formation" "" "URL:DemoBox"
  WriteRegStr HKCU "Software\Classes\agent-formation" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\agent-formation\shell\open\command" "" '${AF_AGENT} lien "%1"'
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Agent-Formation"
  ; L'installateur est en 32 bits : sans cela, Windows chercherait conhost.exe dans SysWOW64, où il n'existe pas.
  ${DisableX64FSRedirection}
  Delete "$SMSTARTUP\Agent-Formation.lnk" ; Le nom d'avant DemoBox.
  CreateShortCut "$SMSTARTUP\DemoBox.lnk" "$SYSDIR\conhost.exe" '--headless "$INSTDIR\resources\agent\agent-formation.exe" servir' "$INSTDIR\resources\agent\agent-formation.exe" 0 SW_SHOWMINIMIZED
  Exec '${AF_AGENT} servir'
  ${EnableX64FSRedirection}
!macroend

!macro customUnInstall
  nsExec::Exec '"$SYSDIR\taskkill.exe" /IM agent-formation.exe /F'
  DeleteRegKey HKCU "Software\Classes\agent-formation"
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Agent-Formation"
  Delete "$SMSTARTUP\Agent-Formation.lnk"
  Delete "$SMSTARTUP\DemoBox.lnk"
!macroend
