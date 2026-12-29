# Fork d'Agent-Formation

Fork léger d'[OpenScreen](https://github.com/getopenscreen/openscreen), base `79ead01d` (après v2.1.2), licence MIT conservée.

Changements :
- nom, icônes, couleurs et polices DemoBox (`src/styles/design-tokens.css`, `src/styles/fonts.css`, `icons/`), demande d'étoile GitHub retirée ;
- identifiant d'application ;
- comptage d'usage retiré de l'application et de `openscreen mcp` ;
- vérification et téléchargement des mises à jour pointés sur ce dépôt.

Tout le reste doit rester identique à l'original, pour resynchroniser facilement. L'agent vit dans `agent/` du dépôt Agent-Formation et pilote ce fork par `mcp`.
