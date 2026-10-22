
 /* convective_rolls.edp Vortex caused by free convection
 *
 *  Solves the Laplace Equation on a parallel plate capacitor boundary.
 *  P1 Elements are used in written in order to be plot with Matlab / Octave.
 *
 * Author: Chloros2 <chloros2@gmx.de>
 * Created: 2018-05-19
 *
 * Copyright (C) 2018 Chloros2 <chloros2@gmx.de>
 *
 * This program is free software: you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hopeC that it will be useful, but
 * WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see
 * <https://www.gnu.org/licenses/>.
 *
 */

include "ffmatlib.idp"

load "UMFPACK64";

 // prametres 
   real lambda=1.;
   real delta=5e-3;
   real gamma=1e-2;
   real beta = .1;
   real T=1000.5;
   int n = 180;
   real dt = .1;
   real d1=1e-5;
   real d2=0;
   real b=.5;
   int c=2.;
   int e=3.;
   int a=1.;
   real r=1.25;
   int[int] dirhomo = [1,1,1,1];
 
  border g1(t=1.25, 0){x=0; y=t; label=1;};
  border g2(t=0, 2.5){x=t; y=0; label=1;};
  border g3(t=0, 1.25){x=2.5; y=t; label=1;};
  border g4(t=0, pi){x=r+r*cos(t); y=r+r*sin(t); label=1;};
  
  mesh Th=buildmesh( g1(n)+g2(n)+g3(n)+g4(2*n) );
  plot(Th);

   func data1 =a*( x<r & y<r );
   func data2 = .1*( y>=r );  
   //func data2 = 0.1*( r-sqrt(r^2-(r-y)^2)<x & x<r+sqrt(r^2-(r-y)^2) & r<=y & y<r+sqrt(r^2-(r-x)^2) );  

  // fespace
  fespace Vh(Th,P2);
   Vh  v1, u1, phi, u1chap, f, f1, f0, u0, v0, u, v, up;
    u0=data1; 
    v0=data2;     
// cout<<"u0="<<u0<<endl;
// cout<<"v0="<<v0<<endl;
 plot(Th, u0, fill=1, dim=3);
 plot(Th, v0, fill=1, dim=3);
   
  savemesh(Th,"dask2.msh");
  ffSaveVh(Th,Vh,"d_Vh.txt");
  ffSaveData(u0,"d_u0.txt");
  ffSaveData(v0,"d_v0.txt");
 // Macro 
 macro Grad2(phi)[dx(phi), dy(phi)] // EOM

 // func f0 et f1
   f0 = -u0^3+(1+beta)*u0^2-beta*u0;
// cout<<"f0="<<f0<<endl;
   
 solve dask1(v1, phi, solver=UMFPACK) = int2d(Th)( v1*phi/dt+d2*b*Grad2(v1)'*Grad2(phi))
                                            - int2d(Th)( v0*phi/dt-d2*b*Grad2(v0)'*Grad2(phi))
                                            - int2d(Th)( lambda*delta*u0*phi )+int2d(Th)( lambda*gamma*v1*phi )
                                            + on(dirhomo, v1=0);
  
 solve dask2(u1chap, phi, solver=UMFPACK)=int2d(Th)( c*u1chap*phi/dt+d1*Grad2(u1chap)'*Grad2(phi) )
                                             -int2d(Th)( c*u0*phi/dt ) 
                                               - int2d(Th)(lambda*f0*phi)
                                               + int2d(Th)(lambda*v1*phi)
                                               + on(dirhomo, u1chap=0);
 
  f1 = -u1chap^3+(1+beta)*u1chap^2-beta*u1chap;
// cout<<"f1="<<f1<<endl;
 solve dask3(u1, phi, solver=UMFPACK) = int2d(Th)(u1*phi/dt+d1*b*Grad2(u1)'*Grad2(phi))
                                         - int2d(Th)(u0*phi/dt-d1*b*Grad2(u0)'*Grad2(phi)) 
                                         - int2d(Th)(lambda*f1*phi)
                                         + int2d(Th)( lambda*v1*phi )
                                         + on(dirhomo, u1=0);
  
 problem dask4(v, phi, solver=UMFPACK) = int2d(Th)(v*phi/dt+d2*b*Grad2(v)'*Grad2(phi))
                                            - int2d(Th)(v1*phi/dt-d2*b*Grad2(v1)'*Grad2(phi)) 
                                            - int2d(Th)(lambda*delta*u1*phi)+int2d(Th)(lambda*gamma*v*phi)
                                            + on(dirhomo, v=0);
    up = b*(e*u1-u0);
    f = -up^3+(1+beta)*up^2-beta*up;
 problem dask5(u, phi, solver=UMFPACK) = int2d(Th)(u*phi/dt + d1*b*Grad2(u)'*Grad2(phi))
                                         - int2d(Th)(u1*phi/dt - d1*b*Grad2(u1)'*Grad2(phi)) 
                                         - int2d(Th)(lambda*f*phi)
                                         + int2d(Th)( lambda*v*phi )
                                         + on(dirhomo, u=0); 
 
  for(real t=2; t<=T; t+=dt)
   {                                                  
    dask4;
    dask5;
      v1=v;
      u0=u1;
      u1=u;
//    cout<<"u0="<<u0<<endl;
//    cout<<"u1="<<u1<<endl;
    plot(u, wait=1, cmm="t="+t+"[sec]");
    up = b*(e*u1-u0);
    f = -up^3+(1+beta)*up^2-beta*up;
//    cout<<"up="<<up<<endl;
//    cout<<"f="<<f<<endl;
 
  ffSaveData(u,"d_u.txt");
  ffSaveData(v,"d_v.txt");
  };