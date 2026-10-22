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

%Reads a FreeFem++ mesh created with the savemesh(Th,"mesh.msh"); command
[p,b,t]=ffreadmesh('spiral.msh');
[Vh]=ffreaddata('spiral_Vh.txt');
[u0]=ffreaddata('spiral_u0.txt');
[v0]=ffreaddata('spiral_v0.txt');
[b0]=ffreaddata('spiral_b0.txt');

ffpdeplot(p,b,t, 'Mesh','on','XLim',[0 3],'YLim',[0 3]);
 figure;  
 
ffpdeplot(p,b,t, ...
         'VhSeq',Vh, 'Mesh','off', ...
         'Boundary','off', ...
         'XYData',u0,'CColor','b',...
         'Zstyle', 'continuous',...
         'Title', 'Solution initiale u0', ...
         'ColorMap','jet',...
         'ColorBar','on','XLim',[0 3],'YLim',[0 3],'Zlim',[0 1] );      
 figure;
 
ffpdeplot(p,b,t,...
        'VhSeq',Vh,'Mesh','off',...
         'XYData',v0,'ZStyle','continuous', ...
         'Boundary','off','CColor','b',...
         'ColorMap','jet',...
         'Title','Solution initiale v0',...
         'ColorBar','on','XLim',[0 3],'YLim',[0 3],'Zlim',[0 0.5]);
  figure;  
   
ffpdeplot(p,b,t,...
         'VhSeq',Vh,'Mesh','off',...
         'Boundary','off',...
         'XYData',b0,'ZStyle','continuous', ...
         'CColor','b',...
         'ColorMap','parula',...
         'ColorBar','on','XLim',[0 3],'YLim',[0 3],'Zlim',[0 1]);
  