# Export Windows et GitHub Releases

Le projet est désormais basé sur Godot 4. Le preset Windows se trouve dans `export_presets.cfg`.

## Export local
1. Installer Godot 4.4.
2. Dans Godot : Éditeur > Gérer les modèles d'exportation.
3. Installer les modèles correspondant à la version de Godot.
4. Projet > Exporter > Windows Desktop.
5. Exporter vers `Build/Windows/CART3R_CITY.exe`.

L'exécutable doit rester avec le fichier de données `.pck` généré par Godot. Pour distribuer le jeu, compresser ensemble l'exécutable et ce fichier.

## Publication
Le workflow GitHub Actions est prévu pour produire l'archive Windows à partir d'un tag de version. Une archive de jeu n'est pas encore un installateur Windows avec assistant : l'installateur Setup.exe sera ajouté après validation du premier export jouable.
