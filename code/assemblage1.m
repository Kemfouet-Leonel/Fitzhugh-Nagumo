% =========================================================================
% SCRIPT MATLAB : ANALYSE ET REPRÉSENTATION DES RÉSULTATS ÉLECTROCHIMIQUES
% =========================================================================
%vortex_rolls.m Free convection problem between to flat plates
%
% Author: Chloros2 <chloros2@gmx.de>
% Created: 2018-05-13
%
% Copyright (C) 2018 Chloros2 <chloros2@gmx.de>
%
% This program is free software: you can redistribute it and/or modify it
% under the terms of the GNU General Public License as published by
% the Free Software Foundation, either version 3 of the License, or
% (at your option) any later version.
%
% This program is distributed in the hope that it will be useful, but
% WITHOUT ANY WARRANTY; without even the implied warranty of
% MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
% GNU General Public License for more details.
%
% You should have received a copy of the GNU General Public License
% along with this program.  If not, see
% <https://www.gnu.org/licenses/>.
%

clear all;
close all;

addpath('ffmatlib');


% Reconstruction du domaine du Graphène (Bloc 1)

addpath(genpath('..'));

 %Reads a FreeFem++ mesh created with the savemesh(Th,"mesh.msh"); command
[p1,b1,t1]=ffreadmesh('bloc1.msh');
[Wh1]=ffreaddata('bloc_Wh1.txt');
[E]=ffreaddata('bloc1_E.txt');

[p2,b2,t2]=ffreadmesh('bloc2.msh');
[Wh2]=ffreaddata('bloc_Wh2.txt');
[u]=ffreaddata('bloc2_u.txt');
fprintf('Valeur minimale de u : %g\n', min(u));
fprintf('Valeur maximale de u : %g\n', max(u));

[p3,b3,t3]=ffreadmesh('bloc3.msh');
[Wh3]=ffreaddata('bloc_Wh3.txt');
[Cox]=ffreaddata('bloc3_Cox.txt');
[Cred]=ffreaddata('bloc3_Cred.txt');


%%  CHARGEMENT DES DONNÉES TEMPORELLES (FICHIER BLOC 3)
fprintf('Chargement des chroniques temporelles...\n');
data_time = load('bloc3.txt');

time = data_time(:,1);     % Colonne 1 : Le temps t (s)
Eram = data_time(:,2);     % Colonne 2 : La rampe de potentiel Eram (V)
I_farad = data_time(:,3);  % Colonne 3 : L'intensité du courant faradique I (A)
Cox_surf = data_time(:,4); % Colonne 4 : Concentration superficielle Cox (mol/m³)
Cred_surf = data_time(:,5);% Colonne 5 : Concentration superficielle Cred (mol/m³)

%% 3. CRÉATION DES GRAPHIQUES DE POST-TRAITEMENT

% -------------------------------------------------------------------------
% FIGURE 1 : Cartographies spatiales 2D des potentiels (Graphène et DCE)
% -------------------------------------------------------------------------
figure('Name', 'Profils de Potentiel Électrique', 'NumberTitle', 'off');

ffpdeplot(p1,b1,t1, 'Mesh','on','XLim',[0 2.5],'YLim',[0 2.5]);
 figure;  
  
ffpdeplot(p1,b1,t1, ...
         'VhSeq',Wh1, 'Mesh','off', ...
         'Boundary','on',...
         'XYData',E,'Zstyle','continuous',...
         'ColorMap',jet(200),'ColorBar','on',...
         'ColorRange', [0, 1], ...
         'XLim',[0 2.5],'YLim',[0 2.5],'ZLim',[0 2.5] );         
 figure;

 ffpdeplot(p2,b2,t2, 'Mesh','on','XLim',[0 2.5],'YLim',[0 2.5]);
 figure;  
  
ffpdeplot(p2,b2,t2, ...
         'VhSeq',Wh2, 'Mesh','off', ...
         'Boundary','off',...
         'XYData',u,'Zstyle','continuous',...
         'ColorMap',jet(200),'ColorBar','on',...
         'ColorRange', [0, 1], ...
         'XLim',[0 2.5],'YLim',[0 2.5],'ZLim',[0 2.5] );         
 figure;


ffpdeplot(p1, b1, t1, 'VhSeq', Wh1, 'XYData', E, 'ColorBar', 'on', 'ColorRange', [0, 1]);
title('Distribution du potentiel E dans le feuillet de Graphène');
xlabel('Axe X (m)'); ylabel('Axe Y (m)');


figure;
ffpdeplot(p2, b2, t2, 'VhSeq', Wh2, 'XYData', u, 'ColorBar', 'on', 'ColorRange', [0, 1]);
title('Distribution du potentiel u dans la Double Couche (DCE)');
xlabel('Axe X (m)'); ylabel('Axe Y (m)');


% -------------------------------------------------------------------------
% FIGURE 2 : Évolution des concentrations à l'interface en fonction du temps
% -------------------------------------------------------------------------
figure('Name', 'Cinétique des Concentrations', 'NumberTitle', 'off');
plot(time, Cox_surf, 'b-', 'LineWidth', 2); hold on;
plot(time, Cred_surf, 'r--', 'LineWidth', 2);
grid on;
title('Concentrations superficielles à l''interface en fonction du temps');
xlabel('Temps (s)');
ylabel('Concentrations (mol/m³)');
legend('Cox (Oxydant)', 'Cred (Réduit)', 'Location', 'Best');

% -------------------------------------------------------------------------
% FIGURE 3 : Intensité Faradique et Rampe de potentiel vs Temps
% -------------------------------------------------------------------------
figure('Name', 'Réponses Temporelles Électrochimiques', 'NumberTitle', 'off');

% Double axe Y pour superposer proprement le potentiel et le courant[p1,b1,t1]=ffreadmesh('bloc1.msh');
%[Wh1]=ffreaddata('bloc_Wh1.txt');
%[E]=ffreaddata('bloc1_E.txt');

% On utilise plotyy pour gérer le double axe Y de manière native sous Octave
[ax, h1, h2] = plotyy(time, I_farad, time, Eram);

% Configuration de l'axe de GAUCHE (Courant Faradique)
ylabel(ax(1), 'Intensité du courant Faradique I (A)');
set(h1, 'LineStyle', '-', 'LineWidth', 2, 'Color', 'k');
set(ax(1), 'YColor', 'k');
grid on;
title('Courant faradique');
xlabel('Temps (s)');

figure;
% Configuration de l'axe de DROITE (Rampe de potentiel)
ylabel(ax(2), 'Rampe de potentiel Eram (V)');
set(h2, 'LineStyle', '-.', 'LineWidth', 1.5, 'Color', 'g');
set(ax(2), 'YColor', 'g');
grid on;
title('rampe de potentiel induite au cours du temps');
xlabel('Temps (s)');

% -------------------------------------------------------------------------
% FIGURE 4 : Voltammogramme Cyclique (Intensité vs Rampe de potentiel)
% -------------------------------------------------------------------------
figure('Name', 'Voltammétrie Cyclique', 'NumberTitle', 'off');
plot(Eram, I_farad, 'm-', 'LineWidth', 2.5);
grid on;
title('Voltammogramme cyclique : I = f(E_{ram})');
xlabel('Potentiel appliqué E_{ram} (V)');
ylabel('Intensité du Courant I (A)');

fprintf('Génération des graphiques achevée avec succès.\n');
pause;
