# Générer l'installateur Windows (.exe)

Le dépôt contient un pipeline GitHub Actions qui compile le projet Unreal, le prépare pour Windows et fabrique `CART3R_CITY_Setup.exe` avec Inno Setup.

## Prérequis importants
Unreal Engine n'est pas fourni par GitHub Actions. Il faut un runner Windows auto-hébergé (self-hosted) sur un PC disposant d'une installation Unreal Engine 5.4 et des composants C++ nécessaires.

1. Installe et configure un runner GitHub Actions pour ce dépôt.
2. Ajoute au runner les labels `Windows`, `X64` et `unreal-engine`.
3. Dans Settings > Secrets and variables > Actions > Variables, crée `UE_ROOT` avec le chemin du moteur, par exemple `C:\Program Files\Epic Games\UE_5.4`.
4. Installe Inno Setup 6 et ajoute `ISCC.exe` au PATH (le workflow tente aussi de l'installer avec Chocolatey).
5. Lance Actions > Build Windows installer.

## Publier une Release
Quand le build fonctionne, crée et pousse un tag versionné, par exemple `v0.1.0`. Le workflow compile et joint `CART3R_CITY_Setup.exe` à la GitHub Release correspondante.

## État actuel du jeu
Le dépôt est encore un prototype technique. Le pipeline d'installation ne transforme pas le prototype en jeu complet : une carte jouable, les ressources, les véhicules et le contenu doivent encore être développés. Le premier build peut échouer tant que le projet Unreal n'a pas de niveau de démarrage valide.
