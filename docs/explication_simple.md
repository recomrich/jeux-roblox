# Explication simple (version non-tech)

Tu m’as demandé: **"comment le créer maintenant ?"**

Donc j’ai préparé une **base de jeu Roblox minimale** pour que tu puisses démarrer vite.

## En une phrase
J’ai construit le "moteur" de base d’un jeu où:
1. le joueur gagne de l’or automatiquement,
2. il achète des unités,
3. il fusionne 2 unités identiques pour en créer une plus forte.

## Ce que chaque fichier fait

- `GameBalance.lua`  
  -> c’est le **tableau des réglages** (coût d’invocation, or par seconde, etc.).

- `EconomyService.lua`  
  -> gère l’**argent du joueur** (ajouter de l’or, dépenser de l’or, revenu passif).

- `MergeService.lua`  
  -> gère les **unités** (invoquer et fusionner).

- `GameBootstrap.server.lua`  
  -> c’est le **chef d’orchestre** qui relie tout et expose les actions au client (UI/boutons).

## Ce qui n’est PAS encore fait

- Pas de vraie interface jolie (menus modernes).
- Pas de sauvegarde DataStore complète.
- Pas de boutique Robux branchée de bout en bout.
- Pas de combat PvP avancé.

Donc: c’est un **prototype technique**, pas encore un jeu final publié.

## Pourquoi je l’ai fait comme ça

Tu voulais un jeu addictif avec microtransactions.
Avant les achats et le polish, il faut d’abord une boucle fun qui marche:
**Gagner -> Acheter -> Fusionner -> Progresser**.

C’est exactement ce que cette base met en place.

## Ce que tu dois faire maintenant (simple)

1. Ouvrir Roblox Studio.
2. Copier ces scripts aux bons emplacements.
3. Créer 3 boutons UI: `Summon`, `Merge`, `Shop`.
4. Connecter les boutons aux remotes.
5. Tester si en 10–15 minutes le joueur sent une vraie progression.

Si tu veux, à la prochaine étape je peux te donner:
- le script UI complet prêt à coller,
- un système de sauvegarde,
- et une boutique Robux simple mais efficace.
