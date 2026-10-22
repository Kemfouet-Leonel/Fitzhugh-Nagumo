
function A=assemblage(p,t,dt)
np=size(p,2);     Z0=zeros(3,3);
nt=size(t,2);     A=sparse(3*np,3*np);

for ih=1:nt
    
    tarea = ((p(1,t(2,ih))-p(1,t(1,ih)))*(p(2,t(3,ih))-p(2,t(1,ih)))-((p(1,t(3,ih))-p(1,t(1,ih)))*(p(2,t(2,ih))-p(2,t(1,ih)))))/2;
    GR = (1/(2*tarea))*[ p(2,t(2,ih))-p(2,t(3,ih)) p(1,t(3,ih))-p(1,t(2,ih));
                         p(2,t(3,ih))-p(2,t(1,ih)) p(1,t(1,ih))-p(1,t(3,ih));
                         p(2,t(1,ih))-p(2,t(2,ih)) p(1,t(2,ih))-p(1,t(1,ih))];
                     
    Z = ((3*tarea)/20)*ones(3,1);
    Ael = (tarea/12)*[2 1 1; 1 2 1; 1 1 2];
    omega = (81/280)*tarea + dt*tarea*(81/10)*(GR(1,:)*GR(1,:)' + GR(2,:)*GR(2,:)' + GR(1,:)*GR(2,:)');
    
    Ah = Ael + dt*tarea*GR*GR' -(1/omega)*(Z*Z');
    B1 = -(1/3)*tarea*dt*[GR(:,1)'; GR(:,1)'; GR(:,1)'] + (1/omega)*(-9/20)*dt*tarea*GR(:,1)*Z';
    B2 = -(1/3)*tarea*dt*[GR(:,2)'; GR(:,2)'; GR(:,2)'] + (1/omega)*(-9/20)*dt*tarea*GR(:,2)*Z';
    E = -((tarea^2)/omega)*dt*dt*(81/400)*(GR(:,2)*GR(:,2)' + GR(:,1)*GR(:,1)');
    
    Af = [ Ah  Z0  B1';
           Z0  Ah  B2';
           B1  B2  E  ];
       
     it = [ t(1:3,ih); np + t(1:3,ih); 2*np + t(1:3,ih)];
     
     A(it',it') = A(it',it') + Af;
end

