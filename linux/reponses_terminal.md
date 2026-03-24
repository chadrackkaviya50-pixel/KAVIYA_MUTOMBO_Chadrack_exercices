# Réponses Linux / Terminal

## Question 1 : Navigation et structure Linux
**Objectif** : créer une arborescence `projet-linux` comportant les sous‑répertoires `scripts/`, `logs/`, `sauvegardes/` et `utilisateurs/`, ajouter quelques fichiers et afficher la structure depuis le terminal.

**Commandes à utiliser :**
```bash
# créer l’arborescence
mkdir -p projet-linux/{scripts,logs,sauvegardes,utilisateurs}

# créer trois fichiers dans logs/
touch projet-linux/logs/log1.txt projet-linux/logs/log2.txt projet-linux/logs/log3.txt

# créer deux fichiers dans scripts/
touch projet-linux/scripts/install.sh projet-linux/scripts/cleanup.sh

# afficher l’arborescence complète
tree projet-linux    # si tree n’est pas installé, utiliser ls -R projet-linux
```
*Explications :* `mkdir -p` crée les dossiers parents et enfants en une seule commande. `touch` crée des fichiers vides. `tree` parcourt récursivement les répertoires pour afficher une vue arborescente ; à défaut, `ls -R` liste tous les fichiers et dossiers.

---

## Question 2 : Gestion des permissions
**Objectif** : créer un fichier `deploy.sh` et attribuer les droits 750 (le propriétaire peut lire/écrire/exécuter, le groupe lire/exécuter, les autres aucun droit).

**Commandes :**
```bash
# créer le fichier
touch deploy.sh

# donner les permissions 750
chmod u=rwx,g=rx,o= deploy.sh   # équivaut à chmod 750 deploy.sh

# vérifier les droits
ls -l deploy.sh
```
*Explications :* `chmod u=rwx,g=rx,o=` définit les permissions : u (owner) a tous les droits, g (groupe) a lecture/exécution, o (autres) n’a aucun droit. `ls -l` permet de vérifier la configuration.

---

## Question 3 : Recherche avancée de fichiers
**Objectif** : rechercher des fichiers selon divers critères et supprimer certains temporaires.

**Commandes :**
```bash
# trouver tous les fichiers .log
find . -type f -name "*.log"

# trouver les fichiers de plus de 5 Mo
find . -type f -size +5M

# trouver les fichiers modifiés dans les 2 derniers jours
find . -type f -mtime -2

# supprimer les fichiers temporaires .tmp
find . -type f -name "*.tmp" -delete
```
*Explications :* `find .` lance la recherche à partir du répertoire courant. L’option `-type f` sélectionne uniquement les fichiers. Les filtres `-name`, `-size` et `-mtime` permettent de cibler les fichiers selon leur extension, leur taille ou leur date de modification. L’option `-delete` supprime directement les fichiers trouvés (à utiliser avec précaution).

---

## Question 4 : Analyse de contenu
**Objectif** : manipuler un fichier texte (d’au moins 20 lignes) pour afficher le début et la fin, compter les lignes et rechercher des motifs.

**Commandes :**
```bash
# afficher les 5 premières lignes
head -n 5 journal.txt

# afficher les 5 dernières lignes
tail -n 5 journal.txt

# compter le nombre total de lignes
wc -l < journal.txt

# rechercher les lignes contenant "ERROR" (affiche aussi le numéro de ligne)
grep -n "ERROR" journal.txt

# compter les occurrences du mot "server" (sensible à la casse)
grep -o "server" journal.txt | wc -l

# compter les occurrences en ignorant la casse
grep -oi "server" journal.txt | wc -l
```
*Explications :* `head` et `tail` affichent respectivement le début et la fin du fichier. `wc -l` compte les lignes. `grep -n` recherche un motif et affiche les numéros de ligne. Avec `grep -o`, seules les occurrences du motif sont sorties, ce qui permet de les compter via `wc -l`.

---

## Question 5 : Redirection et pipes
**Objectif** : lister les fichiers, rediriger les sorties dans un fichier, ajouter la date, filtrer certaines lignes et compter des fichiers via un pipe.

**Commandes :**
```bash
# lister les fichiers du répertoire courant et rediriger vers fichiers.txt
ls > fichiers.txt

# ajouter la date actuelle à la fin du fichier (sans écraser)
date >> fichiers.txt

# afficher les lignes contenant .sh
grep "\.sh" fichiers.txt

# compter le nombre de fichiers .txt dans le dossier
ls *.txt | wc -l
# ou de façon plus robuste :
find . -maxdepth 1 -type f -name "*.txt" | wc -l
```
*Explications :* le symbole `>` crée ou écrase un fichier, tandis que `>>` ajoute le contenu à la fin. Les pipes `|` enchaînent les commandes en faisant passer la sortie de l’une en entrée de l’autre.

---

## Question 6 : Processus Linux
**Objectif** : afficher les processus, rechercher un processus par nom, comprendre PID/PPID et stopper un processus proprement ou de force.

**Commandes :**
```bash
# lister tous les processus détaillés
ps aux
# ou utiliser htop (si installé)

# rechercher un processus par nom
pgrep -l nom_processus
# ou : ps aux | grep nom_processus

# envoyer un signal pour arrêter un processus
kill <PID>        # SIGTERM (demande d’arrêt propre)
kill -9 <PID>     # SIGKILL (forçage)
```
*Explications :* le PID (Process ID) est l’identifiant unique du processus, tandis que le PPID est l’identifiant de son processus parent. `kill` envoie un signal à un processus : sans argument, c’est SIGTERM (15), qui laisse au processus l’occasion de se fermer correctement ; SIGKILL (9) force l’arrêt immédiat.

---

## Question 7 : Gestion disque et espace
**Objectif** : surveiller l’utilisation du disque, mesurer la taille d’un dossier et identifier les fichiers volumineux.

**Commandes :**
```bash
# afficher l’espace disque total et disponible
df -h

# afficher la taille d’un dossier précis
du -sh /chemin/du/dossier

# identifier les 5 plus gros fichiers d’un répertoire
find . -type f -exec du -h {} + | sort -hr | head -n 5
# ou avec du seul :
du -ah . | sort -rh | head -n 5

# détecter un disque presque plein (par exemple au-delà de 80 %)
df -h | awk '$5+0 > 80 {print $0}'
```
*Explications :* `df -h` présente l’utilisation du disque par système de fichiers. `du` (disk usage) mesure la taille des dossiers/fichiers. Le tri (`sort -h` ou `-r`) permet de lister les éléments les plus volumineux. On peut surveiller l’utilisation en automatisant un test sur la colonne « Use% » via `awk`.

---

## Question 8 : Utilisateurs et groupes
**Objectif** : créer des utilisateurs et des groupes, ajouter un utilisateur à un groupe et vérifier les groupes d’un utilisateur.

**Commandes :**
```bash
# créer un nouvel utilisateur avec son dossier personnel
sudo useradd -m nouvel_utilisateur

# créer un groupe nommé devops
sudo groupadd devops

# ajouter l’utilisateur au groupe devops
sudo usermod -aG devops nouvel_utilisateur

# vérifier les groupes d’un utilisateur
groups nouvel_utilisateur
# ou : id nouvel_utilisateur
```
*Explications :* la gestion par groupes permet d’accorder des droits collectifs plutôt qu’individuels, facilitant l’administration des accès. `useradd -m` crée le compte et le home de l’utilisateur. `usermod -aG` ajoute l’utilisateur à un groupe existant sans retirer les autres appartenances. Les commandes `groups` ou `id` listent les groupes auxquels appartient un utilisateur.
