
function x = pointfixe(g, x0, Nmax, epsilon)
    
    n = 1;
    x(1) = x0;           
    x(2) = g(x0);        
    epsilon_rel = abs(x(1) - x(2)) / abs(x(2));  
    
    
    while (n < Nmax) && (epsilon_rel > epsilon)
       
        x(n+2) = g(x(n+1));
        n = n + 1;
        epsilon_rel = abs(x(n) - x(n+1)) / abs(x(n+1));
    end
end





















