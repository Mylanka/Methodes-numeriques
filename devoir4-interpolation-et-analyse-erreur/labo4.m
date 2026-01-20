clear; close all;

%Question 1
f = @(x) 1./(1 + x.^2);

n_val1 = [2, 4, 8];
intervalle = linspace(-5, 5, 500);
finterval = f(intervalle);

figure(1)
title('Interpolation pour n=2, 4, 8');
xlabel('x'); ylabel('f(x)');
plot(intervalle, finterval, 'k');
hold on;


for n = [2 4 8]
    h = 10/n;
    i= (0:n);
    xi = -5 + i*h;
    fxi = f(xi);
    [~, ~, ~, fx] = polynome_newton(xi, fxi, intervalle);
    plot(intervalle, fx);
end
    
figure(2)


n_val2 = [2 10 20 30 40];
Erreur = zeros(size(n_val2));

for i = 1:length(n_val2)
    h = 10/n_val2(i);
    j = (0:n_val2(i));
    xi = -5 + j*h;
    fxi = f(xi);
    [~, ~, ~, fx] = polynome_newton(xi, fxi, intervalle);
    Erreur(i) = max(abs(finterval - fx));
end

plot(10./n_val2, Erreur, 'o-');
title("­Erreur du polynôme d'interpolation en fonction de h");
xlabel('h'); ylabel('E(h)');
hold off;
