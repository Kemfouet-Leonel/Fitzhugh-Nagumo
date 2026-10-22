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
[p,b,t]=ffreadmesh('dask21.msh');
[Vh]=ffreaddata('dask21_Vh.txt');
[u0]=ffreaddata('dask21_u0.txt');
[v0]=ffreaddata('dask21_v0.txt');
[u]=ffreaddata('dask21_u.txt');
[v]=ffreaddata('dask21_v.txt');

ffpdeplot(p,b,t, 'Mesh','on','XLim',[0 2.5],'YLim',[0 2.5]);
 figure;  
 
ffpdeplot(p,b,t, ...
         'VhSeq',Vh, 'Mesh','off', ...
         'Boundary','on','contour','on',...
         'XYData',u0,'Zstyle', 'continuous',...
         'ColorMap','parula',...
         'ColorBar','on','XLim',[0 2.5],'YLim',[0 2.5],'ZLim',[0 2.5] );         
 figure;
 
ffpdeplot(p,b,t, ...
         'VhSeq',Vh, 'Mesh','off', ...
         'Boundary','off','contour','on', ...
         'XYData',v0,'Zstyle','continuous',...
          'ColorMap','parula',...
         'ColorBar','on','XLim',[0 2.5],'YLim',[0 2.5],'ZLim',[0 2.5] );  
   figure;  
   
ffpdeplot(p,b,t, ...
         'VhSeq',Vh, 'Mesh','off', ...
         'Boundary','on','contour','on',...
         'XYData',u,'Zstyle', 'continuous',...
         'ColorMap','parula',...
         'ColorBar','on','XLim',[0 2.5],'YLim',[0 2.5],'ZLim',[0 2.5] );          
 figure;
 
ffpdeplot(p,b,t, ...
         'VhSeq',Vh, 'Mesh','off', ...
         'Boundary','off','contour','on', ...
         'XYData',v,'Zstyle','continuous',...
          'ColorMap','parula',...
         'ColorBar','on','XLim',[0 2.5],'YLim',[0 2.5],'ZLim',[0 2.5] );    