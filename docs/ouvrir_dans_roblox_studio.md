# Fichiers prêts à ouvrir dans Roblox Studio

## Option recommandée (Rojo)

1. Installe l'extension **Rojo** dans Roblox Studio.
2. Installe Rojo CLI sur ton PC.
3. Depuis ce repo, lance:
   - `rojo serve`
4. Dans Roblox Studio:
   - ouvre un projet vide,
   - connecte Rojo au `default.project.json`,
   - synchronise l'arborescence.

Le projet contient déjà:
- backend serveur (économie, merge, run, quêtes, persistance),
- remotes,
- UI client basique prête à cliquer,
- bootstrap client pour valider le shop.

## Fichiers ajoutés pour Studio

- `default.project.json` : mapping DataModel Roblox.
- `src/StarterGui/TycoonUI.client.lua` : UI jouable (Summon/Merge/Run/Claim).
- `src/StarterPlayer/StarterPlayerScripts/ClientBootstrap.client.lua` : init client + test shop.

## Test rapide dans Studio

1. Clique `Play`.
2. Vérifie le panneau UI en haut à gauche.
3. Clique `Summon Unit` plusieurs fois.
4. Clique `Merge Slot 1 + 2`.
5. Clique `Start Run`.
6. Vérifie que l'or et la vague évoluent.
