# Numerical Approximation Schemes and Error Analysis for the 2D Fitzhugh-Nagumo System

Ce dépôt rassemble l'ensemble des codes source, des scripts de maillage et des résultats de simulations numériques développés dans le cadre de mes travaux de **Master 2 en Mathématiques Appliquées, Modélisation Mathématique et Calcul Scientifique** (Université de Yaoundé I). 

Ces travaux de recherche ont conduit à la publication d'un article scientifique dans une revue internationale à comité de lecture :

> 📄 **Article associé :**
> **S. Dawe, M.S. Daoussa Haggar, L. Kemfouet Tsopze, M. Mbehou**, *« Error analysis of Crank–Nicolson-FEM for Fitzhugh–Nagumo system with Robin boundary conditions »*, **Partial Differential Equations in Applied Mathematics**, vol. 13, 2025, 101045.  
> [DOI / Article Elsevier](https://www.sciencedirect.com/journal/partial-differential-equations-in-applied-mathematics)

---

## 📑 Description du Projet

Le système de **Fitzhugh-Nagumo** est un modèle d'équation aux dérivées partielles (EDP) de réaction-diffusion non linéaire décrivant la propagation des signaux électriques dans les milieux excitables (tels que la conduction cardiaque et la dynamique neuronale).

L'objectif de ce projet est d'étudier l'existence, la stabilité et l'analyse d'erreur d'un schéma de discrétisation combinant :
- **Discrétisation temporelle :** Schéma de Crank-Nicolson (ordre 2).
- **Discrétisation spatiale :** Méthode des Élément Finis (FEM) Lagrange ($P_1$ et $P_2$).
- **Conditions aux limites :** Conditions non homogènes de type Robin.

Les résultats théoriques d'estimation d'erreur sont validés numériquement à travers plusieurs simulations en 1D et 2D (notamment la formation d'ondes en spirale).

---

## 🛠️ Travaux Réalisés & Contributions

Dans le cadre de cette recherche, j'ai pris en charge :
1. **Formulation Variationnelle & Analyse Numérique :** Dérivation de la formulation faible du système couplé non linéaire avec conditions de Robin et preuve de convergence/stabilité du schéma Crank-Nicolson-EF.
2. **Implémentation sous FreeFem++ (`.edp`) :**
   - Génération de maillages non structurés 1D et 2D (`Maillge_1D.edp`, `mbehou.edp`, `fhn.edp`).
   - Discrétisation spatiale par éléments finis $P_1$ et $P_2$.
   - Implémentation du suivi temporel par Crank-Nicolson et résolution des systèmes linéaires à chaque pas de temps.
3. **Scripts de Couplage & Traitement MATLAB (`.m`) :**
   - Écriture de scripts d'assemblage des matrices (`assemblage.m`, `assemblage0.m`, `assemblage1.m`).
   - Analyse de la convergence spatio-temporelle et extraction des erreurs $L^2$ et $H^1$.
4. **Post-Traitement & Visualisation :**
   - Génération des figures des solutions ($u, v$), des maillages et des structures dynamiques complexes (ondes spirales).

---

## 📁 Structure du Dépôt

```text
.
├── code/                         # Scripts de calculs et assemblages
│   ├── assemblage.m              # Script principal d'assemblage MATLAB
│   ├── assemblage0.m / .1.m      # Variantes d'assemblage et matrices
│   ├── assemblage11.edp          # Code FreeFem++ pour l'assemblage EF
│   ├── dask.edp / dask.m         # Scripts de simulation et traitement
│   └── dask.msh / dask2.edp      # Fichiers de maillage et variantes
├── figure_matlab/                # Données graphiques et résultats
│   ├── solution_P1(dask)/        # Solution numérique avec éléments finis P1
│   ├── solution_P2(dask2)/       # Solution numérique avec éléments finis P2
│   ├── solution_P2(dask11 / 21 / 22 / 23)/ # Tests de convergence spatio-temporelle
│   └── Spiral/                   # Capture de la dynamique de l'onde spirale (PNG)
├── fhn.edp.htm                   # Fichier de description/exportation HTML
├── FHN                           # Binaire / Exécutable de simulation
├── maillage.msh                  # Fichier de maillage 2D (GMSH / FreeFem++)
├── Maillge_1D.edp                # Génération de maillage et test 1D
└── README.md                     # Documentation du projet
