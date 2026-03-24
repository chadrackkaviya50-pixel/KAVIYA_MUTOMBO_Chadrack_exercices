# Projet d'exercices Linux, Bash, Python, Réseau et AWS

Ce dépôt contient les solutions aux exercices décrits dans la consigne finale. La structure reprend les sous-dossiers par thématique.

## Structure du dépôt

- **bash/** : scripts Bash pour les questions 9 à 16.
- **python/** : scripts Python pour les questions 17 à 23.
- **linux/reponses_terminal.md** : réponses détaillées aux questions Linux/terminal (questions 1 à 8).
- **packet-tracer/** : fichiers de description pour les exercices Packet Tracer (questions 24 à 26) et un dossier `captures/` destiné à stocker des captures d'écran.
- **aws/question30_lambda.py** : fonction AWS Lambda pour la question 30.
- **README.md** : ce fichier décrivant le contenu et donnant quelques indications de mise en route.

## Utilisation

### Scripts Bash

Les scripts se trouvent dans le dossier `bash/` et sont exécutables. Pour les exécuter :

```bash
cd bash
chmod +x question9.sh  # à faire une seule fois pour rendre le script exécutable
./question9.sh
```

Chaque script résout un exercice : salutation, vérification de fichier, sauvegarde, analyse de logs, FizzBuzz, surveillance d'espace disque, création d'utilisateurs et génération d'un rapport système.

### Scripts Python

Les programmes Python sont dans `python/`. Ils réalisent l’analyse de mots, la gestion de fichiers CSV, la validation de mot de passe, la surveillance de dossier, le journal d’accès, la validation d’adresses IP et la recherche dans des logs. Pour exécuter un script :

```bash
cd python
python3 question17.py
```

### Packet Tracer

Les fichiers `q24.pkt`, `q25.pkt` et `q26.pkt` sont des placeholders textuels décrivant les topologies à réaliser dans Cisco Packet Tracer. Ils expliquent comment disposer les PC, switches et routeurs et quelles adresses IP utiliser. Vous devez créer les projets dans Packet Tracer selon ces indications. Les captures d’écran associées peuvent être placées dans `packet-tracer/captures/`.

### AWS Lambda

Le fichier `aws/question30_lambda.py` contient une fonction Lambda qui accueille un événement avec un champ `nom` et renvoie un message de bienvenue. Elle peut être déployée sur AWS Lambda via la console AWS ou l’interface CLI.

## Procédure pour mettre en ligne le projet sur GitHub

1. **Créer un compte GitHub** (si ce n’est pas déjà fait) sur [github.com](https://github.com/).
2. **Installer Git** sur votre machine : sur Linux : `sudo apt install git`. Vérifiez l’installation avec `git --version`.
3. **Initialiser le dépôt local** :
   ```bash
   cd /chemin/vers/nom-prenom-exercices
   git init
   git add .
   git commit -m "Initial commit des exercices"
   ```
4. **Créer un nouveau dépôt sur GitHub** :
   - Connectez‑vous sur GitHub.
   - Cliquez sur le bouton **New repository**.
   - Donnez-lui un nom (par exemple `nom-prenom-exercices`), choisissez **Public** ou **Private**, puis validez.
5. **Lier le dépôt local au dépôt distant** :
   GitHub vous affiche l’URL du dépôt (par ex. `https://github.com/votre-utilisateur/nom-prenom-exercices.git`). Dans votre terminal :
   ```bash
   git remote add origin https://github.com/votre-utilisateur/nom-prenom-exercices.git
   ```
6. **Envoyer vos fichiers sur GitHub** :
   ```bash
   git push -u origin master
   ```
   (ou `main` selon le nom de la branche par défaut).
7. **Vérifier sur GitHub** que les fichiers apparaissent dans le dépôt en ligne. Vous pouvez ensuite partager le lien du dépôt et, si besoin, générer une archive (bouton **Code** > **Download ZIP**) pour fournir une copie de secours.

N’oubliez pas d’ajouter un fichier `.gitignore` pour exclure les fichiers ou dossiers sensibles avant de pousser, si nécessaire.
