format long e  

f = @(x) exp(x - 4) - x + 1;

% Q1.b) Bissection
x1 = 1;
x2 = 2;
N  = 38;        
epsilon = 0.5e-12;

x = bissection(f, x1, x2, N, epsilon);
r = x(end); 
k = 1:length(x)-1; 
err = abs(x(1:end-1) - r);

figure(1);
h1 = semilogy(k, err, 'b'); 
xlabel('Itération n')
ylabel('|x_n - r|')
title({'Erreur absolue des méthodes numériques', ...
       'en fonction du nombre d’itérations'})
hold on
%disp(r);
% Q3) Point fixe
g = @(x) exp(x - 4) + 1;
x0 = 1.5;
Npf = 100;
epsilonpf = 1e-10;

xp = pointfixe(g, x0, Npf, epsilonpf);
kp = 1:length(xp)-1;
errp = abs(xp(1:end-1) - r);

h2 = semilogy(kp, errp, 'Color',[0.5 0 0]);  



% Q4) Exemple de divergence du point fixe
x0 = fzero(f, 5);  
%disp(x0);

g = @(x) exp(x-4) + 1;
x0 = 5.5052416;   
Nd = 100;                
epsilon = 1e-10;       

xn = pointfixe(g, x0, Nd, epsilon);
n = 0:(length(xn)-1);

figure(2);
semilogy(n, abs(xn), 'ro-')  
xlabel('n');
ylabel('|x_n|');
title({['Divergence de la suite en échelle logarithmique'], ...
       ['lorsque x_0 = ', num2str(x0)]});

% Q5) Newton 
df = @(x) exp(x - 4) - 1;
x0 = 1.5;
Nn = 50;
epsilonn = 1e-12;

xn = isaac(f, df, x0, Nn, epsilonn);
kn = 1:length(xn)-1;
err_n = abs(xn(1:end-1) - r);

figure(1)
hold on
h3 = semilogy(kn, err_n, 'Color',[0 0.5 0]); 

legend([h1 h2 h3], {'Bissection','Point fixe','Newton'}, 'Location','northeast')













