# Gameplay approfondi (version production)

## Vision finale

Le joueur enchaîne des runs rapides, optimise son équipe via fusion, complète des quêtes et améliore son économie sur le long terme.

## Systèmes implémentés côté serveur

- Profil joueur avec sauvegarde DataStore et autosave.
- Économie persistante (or).
- Inventaire d’unités + fusion.
- Quêtes progressives à récompenses.
- Simulation de run (vague atteinte, victoire/défaite, récompenses).
- Remotes serveur prêts pour UI + shop.

## Boucle minute par minute

1. Reconnexion: restauration profil.
2. Le joueur invoque/fusionne.
3. Le joueur lance une run.
4. Récompense de run.
5. Quêtes validées puis claim.
6. Recommencer avec une équipe plus puissante.

## Roadmap immédiate

1. UI client branchée aux remotes.
2. Boutique Robux réelle (IDs produits/gamepass).
3. Événements live hebdo.
4. Matchmaking co-op boss.
