clear; close all;


f = @(x) 1./(1 + x.^2);
intervalle = linspace(-5, 5, 500);
finterval = f(intervalle);

%Question 1
n_val1 = [2, 4, 8];
figure(1)
colors = ['k';      
          'r';      
          'g';      
          'b'];  
plot(intervalle, finterval, 'Color', colors(1,:));
labels = {'f(x)'};
hold on;
for k = 1:length(n_val1)
    n = n_val1(k);
    h = 10/n;
    i = (0:n);
    xi = -5 + i*h;
    fxi = f(xi);
    [~, ~, ~, fx] = polynome_newton(xi, fxi, intervalle);
    plot(intervalle, fx, 'Color', colors(k+1,:));  
    labels{end+1} = ['Interpolation n = ' num2str(n)];
end
  
legend(labels, 'Location', 'best', 'FontSize', 12, 'LineWidth', 2);
title('Interpolation pour n=2, 4, 8');
xlabel('x'); ylabel('f(x)');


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

loglog(10./n_val2, Erreur, 'o-');
title("­Erreur absolue d'interpolation sur x = [-5, 5]");
xlabel('h'); ylabel('E(h)');
hold off;


%Question 2

figure(3);
clf;

n_quad = [2 4 6]; 

hold on;

plot(intervalle, finterval, 'k', 'LineWidth', 2, 'DisplayName', 'f(x)');
Q = zeros(size(intervalle));
for idx = 1:length(n_quad)
    n = n_quad(idx);
    h = 10/n;
    i = 0:n;
    xi = -5 + i*h;
    Q = zeros(size(intervalle));  
    
    for k = 1:2:n-1
        xvalues = xi(k:k+2);
        fxvalues = f(xvalues);
        morceau = (intervalle >= xvalues(1) & intervalle <= xvalues(3));
        xmorceau = intervalle(morceau);
        [~, ~, ~, Qx] = polynome_newton(xvalues, fxvalues, xmorceau);
        Q(morceau) = Qx;
    end
    if idx == 1
        plot(intervalle, Q, 'r','LineWidth', 2, 'DisplayName', 'Q_2(x)');
    elseif idx == 2
        plot(intervalle, Q, 'g', 'LineWidth', 2, 'DisplayName', 'Q_4(x)');
    else
        plot(intervalle, Q, 'b', 'LineWidth', 2, 'DisplayName', 'Q_6(x)');
    end
    
end
legend('show', 'Location', 'best',  'LineWidth', 2, 'FontSize', 12);
xlabel('x'); ylabel('Q(x)');
title('Interpolation quadratique par morceaux');




n_val3 = [2, 10, 20, 30, 40, 50];
Erreur_Q = zeros(size(n_val3));
h_quad = 10./n_val3;
hold on;

for i = 1:length(n_val3)
    n = n_val3(i);
    h = 10/n;
    i_index = 0:n;
    xi = -5 + i_index*h;
    Q = zeros(size(intervalle));
   
    for k = 1:2:n-1
        xvalues = xi(k:k+2);
        fxvalues = f(xvalues);
        morceau = (intervalle >= xvalues(1) & intervalle <= xvalues(3));
        xmorceau = intervalle(morceau);
        [~, ~, ~, Qx] = polynome_newton(xvalues, fxvalues, xmorceau);
        Q(morceau) = Qx;
    end
    
    Erreur_Q(i) = max(abs(finterval - Q));
end








%Question 3

figure(5);
n_values = [2 4 6];
colors = ['k';      
          'r';      
          'g';      
          'b'];    

labels = {'f(x)', 'Spline n = 2', 'Spline n = 4', 'Spline n = 6'};
hold on;

plot(intervalle, finterval, 'Color', colors(1,:));


for k = 1:length(n_values)
    n = n_values(k);
    h = 10/n;
    i = 0:n;
    xi = -5 + i*h;
    fxi = f(xi); 
    [~, ~, Sx] = spline_cubique(xi, fxi, 'nat', intervalle);
   
    plot(intervalle, Sx, 'Color', colors(k+1,:));
end


legend(labels, 'Location', 'best', 'LineWidth', 2, 'FontSize', 12);  
title('Interpolation par une spline cubique');
xlabel('x');
ylabel('S(x)');
hold off;

figure(4);

n_values_error = [2, 10, 20, 30, 40];
E = zeros(size(n_values_error));
h_spline = 10./n_values_error;



for k = 1:length(n_values_error)
    n= n_values_error(k);
    h = h_spline(k);
    i = 0:n;
    xi = -5 + i*h;
    fxi = f(xi); 
    [~, ~, Sx] = spline_cubique(xi, fxi, 'nat', intervalle);

    E_spline(k) = max(abs(finterval - Sx));

end

loglog(h_spline, E_spline, '-o', 'DisplayName', 'Spline cubique');
hold on;


loglog(h_quad, Erreur_Q, '-s', 'DisplayName', 'Quad. morceaux');

xlabel('h');
ylabel('E(h)');
title('Comparaison des erreurs');
legend('show', 'Location', 'best');

hold off;





pentes_spline = [];
for i = 1:length(n_values_error)-1
    pente = log(E_spline(i+1) / E_spline(i)) / log(h_spline(i+1) / h_spline(i));
    pentes_spline = [pentes_spline, pente];
end

pentes_quad = [];
for i = 1:length(n_val3)-1
    pente = log(Erreur_Q(i+1) / Erreur_Q(i)) / log(h_quad(i+1) / h_quad(i));
    pentes_quad = [pentes_quad, pente];
end






