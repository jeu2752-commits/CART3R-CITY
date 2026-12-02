# CART3R CITY

**CART3R CITY** est un projet original de jeu 3D en monde ouvert, développé avec **Godot 4** et destiné à Windows.

## Vision
- Ville fictive originale inspirée des jeux de monde ouvert.
- Caméra à la troisième personne.
- Déplacements à pied et exploration.
- Véhicules, missions, circulation et PNJ à développer.
- Interface et documentation en français.
- Architecture prévue pour accueillir des mods CART3R.

> Ce projet est indépendant. Il ne contient aucun fichier, code, carte ou contenu propriétaire de GTA V. Les mods GTA V ne sont pas directement compatibles : ils doivent être recréés ou adaptés avec autorisation.

## Démarrer le prototype
1. Installer Godot 4.4 ou une version 4.x compatible : https://godotengine.org/download/
2. Télécharger ou cloner ce dépôt.
3. Dans Godot, cliquer sur **Importer** et sélectionner `project.godot`.
4. Ouvrir `Scenes/Main.tscn`, puis appuyer sur **F6** ou lancer le projet avec **F6/F5**.

## Commandes
- Z/Q/S/D ou W/A/S/D : déplacement (selon la disposition clavier).
- Souris : orienter la caméra.
- Espace : saut.
- Échap : libérer/reprendre la souris.

## Génération Windows
Le projet utilise un preset d'export Windows Desktop dans `export_presets.cfg`. L'exécutable final et ses fichiers de données doivent être exportés avec les modèles d'export Godot. Le workflow GitHub Actions prépare une archive Windows lors d'une publication versionnée.

## État
Prototype initial : déplacement 3D, caméra troisième personne et ville procédurale simple. Le monde ouvert complet, les véhicules avancés, les missions et le gestionnaire de mods restent à construire.
