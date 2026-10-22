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

clc
clear all;
close all;

addpath('ffmatlib');

%Reads a FreeFem++ mesh created with the savemesh(Th,"mesh.msh"); command
[p,b,t]=ffreadmesh('uchap.msh');
[Vh]=ffreaddata('uchap_Vh.txt');
[u0]=ffreaddata('uchap_u0.txt');
[v0]=ffreaddata('uchap_v0.txt');
[u1chap]=ffreaddata('uchap_u.txt');
[v1]=ffreaddata('uchap_v.txt');

ffpdeplot(p,b,t, 'Mesh','on','XLim',[0 1],'YLim',[0 1]);
 figure;  
  
ffpdeplot(p,b,t, ...
         'VhSeq',Vh, 'Mesh','off', ...
         'Boundary','off',...
         'XYData',u0,'Zstyle','continuous',...
         'ColorMap',jet(200),'ColorBar','on',...
         'XLim',[0 1],'YLim',[0 1],'ZLim',[0 1] );         
 figure;
 
ffpdeplot(p,b,t, ...
         'VhSeq',Vh, 'Mesh','off', ...
         'Boundary','off',...
         'XYData',v0,'Zstyle','continuous',...
         'ColorMap',jet(200),'ColorBar','on',...
         'XLim',[0 1],'YLim',[0 1],'ZLim',[0 1] );  
   figure;  
   
ffpdeplot(p,b,t, ...
         'VhSeq',Vh, 'Mesh','off', ...
         'Boundary','off',...
         'XYData',u1chap,'Zstyle', 'continuous',...
         'ColorMap',jet(200),...
         'ColorBar','on','XLim',[0 1],'YLim',[0 1]);          
 figure;
 
ffpdeplot(p,b,t, ...
         'VhSeq',Vh, 'Mesh','off', ...
         'Boundary','off',...
         'XYData',v1,'Zstyle','continuous',...
          'ColorMap',jet(200),...
         'ColorBar','on','XLim',[0 1],'YLim',[0 1] );         