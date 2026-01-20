
function x = isaac(f, df, x0, Nmax, epsilon)
    x = x0;
    n = 1;
    Erel = Inf;
    while (n < Nmax) && (Erel > epsilon)
        xn = x(end) - f(x(end)) / df(x(end));
        x(end+1) = xn;
        if abs(x(end-1)) > 0
            Erel = abs(x(end) - x(end-1)) / abs(x(end-1));
        else
            Erel = abs(x(end) - x(end-1));
        end
        n = n + 1;
    end
end








