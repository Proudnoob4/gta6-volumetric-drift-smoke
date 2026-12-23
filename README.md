# Fumée de drift volumétrique — GTA VI (LMB)

Vraie fumée simulée en 3D quand on drifte ou qu'on fait un burnout, à la place des particules du jeu.

![Drift en roadster](docs/drift-roadster.webp)
![Donut vu du dessus](docs/donut-vue-haut.webp)
![Burnout à moto](docs/moto-burnout.webp)

## Ce que ça fait
- Simulation de fluide 3D autour de la voiture (grille de 12,5 cm), traînée de 160 m qui reste sur la piste et se dissipe.
- Volutes qui sortent des pneus arrière, s'épaississent petit à petit et montent avec la chaleur.
- Tourbillon sur le flanc du pneu, du côté intérieur du virage.
- Fumée poussée par ta voiture et par les voitures autour ; elle contourne les voitures garées et ne passe pas sur la carrosserie.
- Éclairée par la scène (jour, nuit, couleur ambiante).
- La fumée de pneus d'origine du jeu est enlevée (réglable).

## Prérequis
1. GTA VI sur PC avec **LMB (LarpMoreBetter) 0.8.1** ou plus récent.
   Vodka 0.8.1 devrait marcher aussi (même base), non essayé. Autres lanceurs : non testés.
2. **VISE** (chargeur de mods) : fourni avec LMB, à installer à part sur Vodka. Testé avec VISE 0.9.1.
3. Carte **NVIDIA RTX**.
4. Dans le jeu : **DLSS + Ray Reconstruction activés**.

Rien d'autre à installer : pas de ReShade, pas de Visual C++.
Testé avec OptiScaler, DLSS 5 NR et MFG Unlocker.

## Installation
Télécharge le zip dans [Releases](../../releases), ferme le jeu, lance `INSTALLER.bat`.
Détails, réglages et dépannage : `LISEZMOI.txt` dans le zip.

## Performances
Environ 2 à 3 ms par image sur RTX 4090 quand il y a de la fumée, quasiment rien sinon (le calcul s'endort 20 s après le dernier drift).

## Comment ça marche
Un greffon VISE (`fumee_drift.asi`) lit la voiture, ses roues, les voitures proches et la caméra à chaque image. Il s'intercale dans l'appel DLSS de LMB : la fumée est simulée et dessinée en calcul Direct3D 12 (`src/fumee.hlsl`), puis ajoutée à l'image juste avant le DLSS. En cas d'erreur il se coupe tout seul et la fumée du jeu revient.

Construire : invite « x64 Native Tools » de Visual Studio, `VISE_SDK` = dossier include du SDK VISE, puis `src/shaders.sh` (dxc) et `src/construit.bat`.

## English

True 3D-simulated drift and burnout smoke for GTA VI on PC, replacing the game's tyre smoke particles.

### Features
- 3D fluid simulation around the car (12.5 cm grid) plus a 160 m world trail that stays on the track and slowly fades.
- Smoke curls out of the rear tyres, thickens gradually and rises with the heat.
- A small swirl on the tyre sidewall, on the inner side of the turn.
- Pushed by your car and by nearby traffic; it flows around parked cars and never covers the bodywork.
- Lit by the scene (day, night, ambient colour).
- The game's own tyre smoke is removed (can be turned off).

### Requirements
1. GTA VI on PC with **LMB (LarpMoreBetter) 0.8.1** or newer.
   Vodka 0.8.1 should work too (same codebase), not tried. Other launchers: untested.
2. **VISE** mod loader: bundled with LMB, install it separately on Vodka. Tested with VISE 0.9.1.
3. **NVIDIA RTX** graphics card.
4. In game: **DLSS and Ray Reconstruction enabled** (LMB only hands the camera to DLSS with Ray Reconstruction).

Nothing else needed: no ReShade, no Visual C++ runtime. Tested alongside OptiScaler, DLSS 5 NR and MFG Unlocker.

### Install
Download the zip from [Releases](../../releases), close the game, run `INSTALLER.bat` (it finds LMB or Vodka on its own, or asks you to drop the game folder in the window). Settings: `bin\plugins\fumee_drift.ini`, reloaded live in game. To remove: `DESINSTALLER.bat`.

### Performance
About 2-3 ms per frame on an RTX 4090 while there is smoke, almost nothing otherwise (the simulation sleeps 20 s after the last drift).

### Troubleshooting
Check `bin\plugins\fumee_drift.log`: "branche sur le DLSS de LMB" then "moteur de fumee pret" means it works; "pas de camera dans l'appel DLSS" means Ray Reconstruction is off. On any error the mod switches itself off and the game's smoke comes back.

### How it works
A VISE plugin (`fumee_drift.asi`) reads the car, its wheels, nearby vehicles and the camera every frame, and hooks LMB's DLSS call: the smoke is simulated and ray-marched in Direct3D 12 compute (`src/fumee.hlsl`) and composited into the frame right before DLSS.

## Crédits
Simulation portée de Volumetric Drift Smoke (Cyberpunk 2077). Utilise [MinHook](https://github.com/TsudaKageyu/minhook) (licence BSD, `src/minhook/LICENSE.txt`).
