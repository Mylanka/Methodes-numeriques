function [x] = pointfixe(g,x0,N,tol)
    % Entrées: 
    % g: fonction de point fixe pour trouver la solution de g(x)=x.
    % x0: valeur initiale dela suite (x_n).
    % N : nombre max d'itérations (critère d'arêt). 
    % tol: tolérance pour l'erreur relative (critère d'arrêt).
    % Sorties: 
    % vecteur x contenant toute la suite (x_n) à partir de n=0 jusqu'au n
    % faisant atteindre l'un des critères d'arrêt.

    %On commence à remplir le vecteur x avec le premier terme, x0:
    x(1)=x0;
    % 1ère itération :
    x1=g(x0); 
    % estimation de l'erreur absolue :
    e_n=abs(x1-x0); 
    % estimation de l'erreur relative :
    errel=e_n/abs(x1);
    % initialisation du compteur:
    n=1;
    % On enregistre le deuxième terme de la suite (x_n) dans x:
    x(n+1)=x1;

    % itérations successives avec critères
    while (errel>tol) & (n <N)
        x0=x1;
        x1=g(x0);
        e_n=abs(x1-x0);
        errel=e_n/abs(x1);
        n=n+1;
        x(n+1)=x1;
    end
end

