# jeux-roblox

Prototype Roblox "merge + tycoon" orienté rétention et microtransactions.

## Fichiers importants

- `docs/comment_le_creer_maintenant.md`: plan d'exécution concret.
- `src/ReplicatedStorage/Config/GameBalance.lua`: paramètres d'économie.
- `src/ServerScriptService/Services/EconomyService.lua`: or passif + dépenses.
- `src/ServerScriptService/Services/MergeService.lua`: invocation + fusion d'unités.
- `src/ServerScriptService/GameBootstrap.server.lua`: bootstrapping et remotes.

- `docs/explication_simple.md`: résumé ultra simple de ce qui a été fait.
- `docs/gameplay_production_plan.md`: vue production des systèmes gameplay avancés.
- `docs/ouvrir_dans_roblox_studio.md`: guide pas à pas pour ouvrir/synchroniser dans Studio.

## Démarrage rapide

1. Ouvre Roblox Studio.
2. Crée la hiérarchie indiquée dans `docs/comment_le_creer_maintenant.md`.
3. Copie-colle chaque script Lua dans l'objet correspondant.
4. Lance Play Solo et appelle les remotes depuis une UI test.
