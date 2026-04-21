# Concept de jeu Roblox addictif et monétisable (sans casser l'expérience)

## 1) Pitch du jeu (fort potentiel)

**Nom de travail :** `Tycoon Merge Arena`

Un jeu hybride entre:
- **Merge** (fusionner des unités)
- **Tycoon** (optimiser une base qui génère des ressources)
- **PvE/PvP léger** (vagues d'ennemis + classement hebdo)

Boucle principale:
1. Le joueur gagne des ressources passivement (base).
2. Il invoque des unités à faible coût.
3. Il fusionne les unités pour créer des versions rares.
4. Il envoie son équipe dans des combats rapides (60–120 sec).
5. Il gagne des récompenses, débloque des zones, améliore sa production.

Ce format est excellent pour la rétention (sessions courtes + progression continue) et la monétisation (boosts, cosmetics, battle pass, accélération).

---

## 2) Boucle de rétention (très importante)

- **Session courte**: 3 à 8 minutes.
- **Objectif clair à chaque connexion**: quêtes journalières + coffre gratuit.
- **Progression visible**: nouveaux visuels d'unités/base tous les 10–15 min.
- **Meta longue**: prestige/rebirth toutes les 2–5 heures de jeu cumulé.

### Cadence de contenu recommandée
- Jour 1: tutoriel + 3 zones.
- Semaine 1: événement simple "double loot".
- Semaine 2: nouveau boss + pet cosmétique.
- Semaine 3: saison 1 (pass).

---

## 3) Monétisation in-game (microtransactions)

## A. Achats one-shot (Dev Products)
- Pack démarrage (prix bas): monnaie + pet rare + skin.
- Coffre instantané (cooldown 8h sinon attente).
- Réanimation/continue après échec de vague.

## B. Gamepasses
- `+2 slots` d'équipe.
- `Auto-merge` (confort).
- `Fast hatch` (ouverture plus rapide).
- `VIP` (zone + badge + bonus mineur permanent).

## C. Monnaies
- **Soft currency**: gagnée en jeu (or).
- **Premium currency**: Robux converti en gemmes.

Toujours permettre un chemin F2P pour éviter la sensation pay-to-win trop forte.

## D. Battle Pass saisonnier
- Piste gratuite + piste premium.
- Missions hebdo simples (jouer 20 min, battre 3 boss, fusionner 30 unités).
- Récompenses majoritairement cosmétiques + boosts modérés.

---

## 4) Offres qui convertissent le mieux

- **Offre de première session** (15 minutes): -60% pack starter.
- **Offre de retour** (après 48h absent): bundle "welcome back".
- **Offre contextuelle**: échec sur boss => proposition de boost temporaire.

Règle: pas plus de 1 popup commercial toutes les 6–8 minutes pour ne pas nuire à la rétention.

---

## 5) Économie équilibrée (anti-frustration)

- Ratio cible progression F2P: un gros unlock toutes les 20–30 min.
- Les achats payants doivent:
  - accélérer,
  - personnaliser,
  - simplifier,
  - mais pas bloquer le contenu principal aux non-payeurs.

Bon signal: les joueurs non-payeurs restent longtemps, les payeurs dépensent par confort/statut.

---

## 6) Analytics minimum à implémenter

Événements à tracker:
- `session_start`, `session_end`
- `tutorial_step_completed`
- `purchase_prompt_shown`
- `purchase_success`
- `battle_started`, `battle_won`, `battle_lost`
- `day1_retained`, `day7_retained`

KPIs cibles de départ:
- D1 retention: 30%+
- D7 retention: 8–12%+
- Conversion payeurs: 1–3%+ (début)
- ARPPU: à améliorer après A/B tests offres

---

## 7) Plan MVP (2 à 4 semaines)

## Semaine 1
- Core loop merge + combat basique.
- 10 unités, 2 maps.
- UI minimale + tutoriel.

## Semaine 2
- Tycoon idle generation.
- Shop (1 gamepass + 2 dev products).
- Quêtes journalières.

## Semaine 3
- Prestige/rebirth.
- Event simple limité dans le temps.
- Battle pass v1.

## Semaine 4
- Optimisation perf mobile.
- Équilibrage economy.
- A/B test pricing (pack starter A/B).

---

## 8) UX mobile (critique sur Roblox)

- Gros boutons (thumb-friendly).
- Feedback visuel immédiat (particles/sounds) à chaque fusion.
- Réduire les textes longs.
- FPS stable > détails graphiques.

---

## 9) Check-list “addictif mais propre”

- Progression claire à court terme.
- Récompense à chaque session.
- Surprise contrôlée (drops rares).
- Objectifs quotidiens/hebdo.
- Social léger (classement, co-op boss).
- Monétisation intégrée sans spam.

---

## 10) Proposition de prochaine étape

Si tu veux, je peux te préparer ensuite:
1. **Un Game Design Document complet** (économie + tables de drop + pricing Robux).
2. **Une structure technique Roblox** (services, modules Lua, DataStore, RemoteEvents).
3. **Le script d'onboarding des 10 premières minutes** (pour maximiser D1).
