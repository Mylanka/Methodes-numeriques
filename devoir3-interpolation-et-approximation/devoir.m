%%%% Script d'appel à mes fonctions préférées  %%%%
% Faisons le vide :
clear all; 
close all;

% Show graph if 1, turn to 0 for debugging values
showGraphs = 1;
% Turn on only for debugging all graphs
debug = 0;

%Valeurs des entrées
tol=0.5e-10; 
N=100;      
x0=1.5;     

% Une belle fonction g
g=@(x) exp(x-4)+1;

% vecteur x contenant toute la suite (x_n) construite avec la methode de point
% fixe x_{n+1}=g(x_n)
x = pointfixe(g,x0,N,tol);

%Calcul des estimations des erreurs absolues
nn=length(x);
erreur=abs(x(1:nn-1)-x(2:nn));






% ---------------- Q1 Steffenson ----------------
% steffenson
s=@(x) x-(g(x)-x)^2/(g(g(x))-2*g(x)+x);

% --- a ---
tol=0.5e-10; 
N=100;      
x0=1.5;     

% vecteur x contenant toute la suite (x_n) construite avec la methode de steffenson
%  x_{n+1}=g(x_n)
xStef = pointfixe(s,x0,N,tol);

%Calcul des estimations des erreurs absolues
nStef=length(xStef);
errStef=abs(xStef(1:nStef-1)-xStef(2:nStef));

% fig 1
if showGraphs & debug
    % Courbe des erreurs absolues en fonction de n, à partir de n=0, en échelle semi-logarithmique (logarithmique en y).
    figure;
    semilogy(0:nn-2,erreur,'r-o','linewidth', 2.0);
    xlabel('n'); 
    ylabel('E(n)'); 
    title('Approximations de la racine de g(x)=exp(x-4)+1, x_0=1.5')

    hold on;

    semilogy(0:nStef-2,errStef,'b-o','linewidth', 2.0);

    legend("Point Fixe","Steffenson");


    hold off;
end

% fig 2
if showGraphs
    figure(2); 
    plot(0:nn-3,erreur(2:nn-1)./erreur(1:nn-2).^1,'r-o','linewidth', 2.0)
    xlabel('n'); 
    ylabel('E_{n+1}/E_n'); 
    title({'Vérification de la convergence linéaire de la méthode du point fixe,' ...
       'g(x)=exp(x-4)+1, x_0=1.5'})
end

% fig 3
if showGraphs
    figure(3); 
    plot(0:nStef-3,errStef(2:nStef-1)./errStef(1:nStef-2).^2,'b-o','linewidth', 2.0)
    xlabel('n'); 
    ylabel('E_{n+1}/E_n^2'); 
    title({'Vérification de la convergence quadratique de la méthode de Steffenson,' ...
       'g(x)=exp(x-4)+1, x_0=1.5'});

end



% --- b ---
tol=0.5e-10; 
N=100;      
x0=6;     

% vecteur x contenant toute la suite (x_n) construite avec la methode de steffenson
%  x_{n+1}=g(x_n)
xStef6 = pointfixe(s,x0,N,tol);

%Calcul des estimations des erreurs absolues
nStef6=length(xStef6);
errStef6=abs(xStef6(1:nStef6-1)-xStef6(2:nStef6));

% fig 4
if showGraphs & debug
    figure(4);
    semilogy(0:nStef6-2,errStef6,'b-o','linewidth', 2.0);
    xlabel('n'); 
    ylabel('E(n)'); 
    title('Approximations de la racine de g(x)=exp(x-4)+1, x_0=6 avec la methode de Steffenson')
end


% fig 5
if showGraphs
    figure(5); 
    plot(0:nStef6-3,errStef6(2:nStef6-1)./errStef6(1:nStef6-2).^2,'b-o','linewidth', 2.0)
    xlabel('n'); 
    ylabel('E_{n+1}/E_n^2'); 
    title({'Vérification de la convergence quadratique de la méthode de Steffenson', ...
       'g(x)=exp(x-4)+1, x_0=6'});
end




% ---------------- Q3 Newton ----------------
% --- a ---

tol=0.5e-10; 
N=100;      
x0=1.5;
newton = @(x) x-(exp(x-4)-x+1)/(exp(x-4)-1);

% vecteur x contenant toute la suite (x_n) construite avec la methode de steffenson
%  x_{n+1}=g(x_n)
xNewt = pointfixe(newton,x0,N,tol);

%Calcul des estimations des erreurs absolues
nNewt=length(xNewt);
errNewt=abs(xNewt(1:nNewt-1)-xNewt(2:nNewt));
% fig 1
if showGraphs & debug
    % Courbe des erreurs absolues en fonction de n, à partir de n=0, en échelle semi-logarithmique (logarithmique en y).
    figure;
    semilogy(0:nn-2,erreur,'r-o','linewidth', 2.0);
    xlabel('n'); 
    ylabel('E(n)'); 
    title('Approximations de la racine de g(x)=exp(x-4)+1, x_0=1.5')

    hold on;

    semilogy(0:nStef-2,errStef,'b-o','linewidth', 2.0);
    semilogy(0:nNewt-2,errNewt,'g-o','linewidth', 2.0);

    legend("Point Fixe","Steffenson","Newton");


    hold off;
end


% --- b ---

tol=0.5e-10; 
N=100;      
x0=6;

% vecteur x contenant toute la suite (x_n) construite avec la methode de steffenson
%  x_{n+1}=g(x_n)
xNewt6 = pointfixe(newton,x0,N,tol);

%Calcul des estimations des erreurs absolues
nNewt6=length(xNewt6);
errNewt6=abs(xNewt6(1:nNewt6-1)-xNewt6(2:nNewt6));


% fig 4
if showGraphs & debug
    figure(4);
    semilogy(0:nStef6-2,errStef6,'b-o','linewidth', 2.0);
    xlabel('n'); 
    ylabel('E(n)'); 
    title('Approximations de la racine de g(x)=exp(x-4)+1, x_0=6')

    hold on;
    semilogy(0:nNewt6-2,errNewt6,'g-o','linewidth', 2.0);

    legend("Steffenson","Newton");

    hold off;
end



% ---------------- Q3 Quasi Newton ----------------
% --- a ---

tol=0.5e-10; 
N=100;      
x0=1.5;
h=10e-4;
f =@(x)exp(x-4)-x+1;
qNewton = @(x)x-(2*h*f(x))/(f(x+h)-f(x-h));

%qNewton = @(x) x-2*h*(exp(x-4)-x+1)/(exp(x+h-4)-exp(x-h-4));

% vecteur x contenant toute la suite (x_n) construite avec la methode de steffenson
%  x_{n+1}=g(x_n)
xqNewt = pointfixe(qNewton,x0,N,tol);

%Calcul des estimations des erreurs absolues
nqNewt=length(xqNewt);
errqNewt=abs(xqNewt(1:nqNewt-1)-xqNewt(2:nqNewt));
% fig 1
if showGraphs
    % Courbe des erreurs absolues en fonction de n, à partir de n=0, en échelle semi-logarithmique (logarithmique en y).
    figure;
    semilogy(0:nn-2,erreur,'r-o','linewidth', 2.0);
    

    xlabel('n'); 
    ylabel('E(n)'); 

    title({'Approximations de r_1 de g(x)=exp(x-4)+1 avec x_0 = 1.5', ...
       ' en échelle semi-logarithmique'});

    hold on;

    semilogy(0:nStef-2,errStef,'b-o','linewidth', 2.0);
    semilogy(0:nNewt-2,errNewt,'g-o','linewidth', 2.0);
    %semilogy(0:nqNewt-2,errqNewt,'y-o','linewidth', 2.0);
    semilogy(0:nqNewt-2, errqNewt, 'y--o', 'linewidth', 2.0);

    legend("Point Fixe","Steffenson","Newton","Quasi-Newton");


    hold off;
end

% --- b ---

tol=0.5e-10; 
N=100;      
x0=6;
h=10e-4;

% vecteur x contenant toute la suite (x_n) construite avec la methode de steffenson
%  x_{n+1}=g(x_n)
xqNewt6 = pointfixe(qNewton,x0,N,tol);

%Calcul des estimations des erreurs absolues
nqNewt6=length(xqNewt6);
errqNewt6=abs(xqNewt6(1:nqNewt6-1)-xqNewt6(2:nqNewt6));


% fig 4
if showGraphs
    figure(4);
    semilogy(0:nStef6-2,errStef6,'b-o','linewidth', 2.0);
    xlabel('n'); 
    ylabel('E(n)'); 
    title({'Approximations de r_2 de g(x)=exp(x-4)+1' ...
       'avec x_0=6 en échelle semi-logarithmique'})

    hold on;
    semilogy(0:nNewt6-2,errNewt6,'g-o','linewidth', 2.0);
    semilogy(0:nqNewt6-2, errqNewt6, 'y--', 'linewidth', 2.0);

    legend("Steffenson","Newton","Quasi-Newton");

    hold off;
end
