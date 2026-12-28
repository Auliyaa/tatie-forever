# Tatie Forever

Un addon World of Warcraft: Forever pour Tatie Crousty, Tatie Roflan et Tatie Flette.
Un joueur passe, vous cliquez, et votre personnage lui demande s'il mange bien.

> *T'es tout maigre !*
> *Alors, c'est pour quand le bac ?*
> *Tatie Crousty fait un bisou qui pique à Bob.*

## Utilisation

- **Clic gauche** sur le bouton : une réflexion au hasard, en `/dire` ou en `/me`.
- **Clic droit** : choisir une phrase par thème, ou masquer le bouton.
- **Glisser** : déplacer le bouton.
- **Raccourci clavier** : *Options > Raccourcis > AddOns > Tatie Forever*. C'est le plus
  rapide : survolez un joueur avec la souris, appuyez sur la touche.

La phrase s'adresse au joueur survolé, sinon au joueur ciblé : elle peut alors utiliser
son nom, s'accorder (*tout maigre / toute maigre*) et se moquer de sa classe. Sans
personne, elle reste générale. Aucune phrase ne revient avant que toutes celles du même
groupe aient été dites.

Chaque tatie a aussi ses propres répliques, reconnues à son nom : il suffit qu'il contienne
`crousty`, `roflan` ou `flette`.

**Pourquoi ce n'est pas automatique ?** En extérieur, le jeu refuse qu'un addon parle sans
un vrai clic ou une vraie touche. Il y a aussi deux secondes d'attente entre deux
phrases, pour ne pas inonder le `/dire`.

## Commandes

| Commande | |
|---|---|
| `/tatie` | lancer une réflexion au hasard |
| `/tatie test` | la même chose, mais vous seul la voyez |
| `/tatie bouton` | afficher ou masquer le bouton |
| `/tatie reset` | remettre le bouton à sa place |
| `/tatie aide` | la liste des commandes |

## Ajouter des phrases

Ouvrez un fichier de `Phrases/` et ajoutez une ligne. Une ligne, une phrase :

| Écriture | Résultat |
|---|---|
| `/me tricote.` | un `/me` au lieu d'un `/dire`, donc à la troisième personne |
| `Bonjour {nom} !` | le nom du joueur ; la phrase ne sort que s'il y en a un |
| `/me fait un bisou[ à {nom}].` | la partie entre crochets disparaît s'il n'y a pas de nom |
| `T'es {tout/toute} maigre`, `t'es arrivé{/e}` | masculin / féminin (masculin par défaut) |

`de {nom}` devient tout seul `d'Arthur` devant une voyelle.

- `Generales.lua` : pour tout le monde, par thème
- `Classes.lua` : selon la classe du joueur
- `Taties.lua` : les répliques propres à chaque tatie. Pour une nouvelle tatie, copiez un
  bloc et changez `name` et `tatie` (un morceau de son nom, en minuscules).

## Installation

Dézippez la dernière version (page *Releases*) dans
`World of Warcraft/_forever_/Interface/AddOns`. Ou, depuis une copie du dépôt :

```
./install.sh "/chemin/vers/World of Warcraft"
```

Relancez le jeu la première fois, puis `/reload` suffit après une modification.

## Développement

Les tests tournent hors du jeu, avec un petit faux client :

```
lua5.1 tests/run.lua      # -v pour lire toutes les phrases
```

Pousser un tag lance les tests, construit le zip et crée la release GitHub. Rien n'est
envoyé sur CurseForge.

```
git tag -a 1.0.0 -m "1.0.0"
git push origin 1.0.0
```

## Licence

Code et textes : MIT. Warcraft et ses personnages appartiennent à Blizzard Entertainment.
Projet de fans, sans lien avec Blizzard.
