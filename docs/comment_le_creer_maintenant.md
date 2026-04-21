# Comment le créer maintenant (plan exécutable)

Ce guide te donne un chemin **pratique** pour lancer un prototype Roblox jouable en 1–2 jours.

## 1) Setup Roblox Studio (30 min)

1. Crée une nouvelle expérience Roblox.
2. Active **Game Settings > Security > Enable Studio Access to API Services** (pour DataStore plus tard).
3. Crée cette arborescence dans l'explorateur:
   - `ReplicatedStorage/Config`
   - `ServerScriptService/Services`
   - `ServerScriptService/GameBootstrap.server.lua`
4. Copie les scripts de ce repo dans ces dossiers.

## 2) Boucle MVP à implémenter d'abord

Objectif de la première version:
- Le joueur gagne de l'or passif.
- Le joueur peut invoquer une unité.
- Le joueur peut fusionner deux unités identiques pour monter de tier.

Ne construis pas le PvP au début. Fais d'abord une progression solo claire.

## 3) Paramètres économie (départ)

- Gain passif: `2 or/sec`.
- Coût invocation de base: `50 or`.
- Multiplicateur coût par tier: `x2.2`.
- Revente d'une unité: `40%` du coût d'achat cumulé.

## 4) Ce que tu dois tester manuellement

- En 5 minutes de jeu, un joueur doit pouvoir faire ses premières fusions.
- En 15 minutes, il doit atteindre un “gros unlock” (nouvelle unité/zone/feature).
- Le shop ne doit pas interrompre l'action trop souvent.

## 5) Prochaine étape immédiate

1. Ajouter une UI simple (3 boutons): `Summon`, `Merge`, `Shop`.
2. Brancher les boutons à des `RemoteEvents`.
3. Logger les événements clés (`summon`, `merge`, `purchase_prompt_shown`).
4. Ajouter 1 gamepass “Auto Merge” et 1 dev product “Starter Pack”.

## 6) Règle produit

Le jeu doit rester fun sans payer. La monétisation doit **accélérer** et **personnaliser**, pas bloquer.
